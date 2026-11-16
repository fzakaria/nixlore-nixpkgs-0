From: "JEFF7712" <rupanpandyan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: only regenerate output-owned module trees
Date: Mon, 16 Nov 2026 19:34:44 +0000
Message-ID: <589138.patch.c17499c6d414@nixpkgs.nixlore.dev>
In-Reply-To: <589138@nixpkgs.nixlore.dev>
References: <589138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589138/commits/c17499c6d4140fa6900daa1ca29a5b5372fda91c
X-GitHub-Login: JEFF7712
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/kmod/aggregator.nix |  2 +-
 pkgs/test/aggregate-modules.nix            | 89 ++++++++++++++++++++++
 pkgs/test/default.nix                      |  2 +
 3 files changed, 92 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/test/aggregate-modules.nix

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index c32e4177e581..434de33806c0 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -37,7 +37,7 @@ buildEnv {
 
     # Regenerate the depmod map files.  Be sure to pass an explicit
     # kernel version number, otherwise depmod will use `uname -r'.
-    if test -w $out/lib/modules/$kernelVersion; then
+    if [[ $(readlink -f "$out/lib/modules/$kernelVersion") == "$out/"* ]]; then
         rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*|cer)
         ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
         cd -- "$out/lib/modules/$kernelVersion"
diff --git a/pkgs/test/aggregate-modules.nix b/pkgs/test/aggregate-modules.nix
new file mode 100644
index 000000000000..3fa99745f78f
--- /dev/null
+++ b/pkgs/test/aggregate-modules.nix
@@ -0,0 +1,89 @@
+{
+  pkgs,
+}:
+let
+  depmod = pkgs.writeShellScriptBin "depmod" ''
+    set -euo pipefail
+    test "$1" = -b
+    base="$2"
+    version="''${@: -1}"
+    printf 'kernel/builtin.ko:\nextra/external.ko:\n' > "$base/lib/modules/$version/modules.dep"
+    touch "$base/depmod-ran"
+  '';
+  fixed = pkgs.callPackage ../os-specific/linux/kmod/aggregator.nix {
+    modules = [ ];
+    kmod = depmod;
+  };
+  script =
+    name: aggregation:
+    pkgs.writeText name ''
+      set -euo pipefail
+      # The harness supplies the build tools and output variable. Exercise the
+      # real aggregation postBuild without sourcing another derivation's setup.
+      source() { :; }
+      ${aggregation.postBuild}
+    '';
+  fixedScript = script "fixed-module-aggregation.sh" fixed;
+in
+pkgs.runCommand "kernel-modules-aggregation-contract" { } ''
+  make_input() {
+    local base="$1/lib/modules/fixture"
+    mkdir -p "$base/kernel"
+    printf 'kernel certificate\n' > "$base/modules.cer"
+    printf 'kernel/builtin.ko\n' > "$base/modules.order"
+    printf 'original dependency map\n' > "$base/modules.dep"
+    printf 'builtin module\n' > "$base/kernel/builtin.ko"
+  }
+
+  digest_input() {
+    find "$1" -type f -print0 | sort -z | xargs -0 sha256sum
+  }
+
+  # A writable input models root's permission bypass in unsandboxed CI. Link
+  # an ancestor directory, as buildEnv does for a single module source.
+  make_input "$TMPDIR/input"
+  digest_input "$TMPDIR/input" > input-before
+  mkdir "$TMPDIR/linked-output"
+  ln -s "$TMPDIR/input/lib" "$TMPDIR/linked-output/lib"
+  # Checking only the last path component for a symlink would miss this case.
+  test ! -L "$TMPDIR/linked-output/lib/modules/fixture"
+  out="$TMPDIR/linked-output" bash ${fixedScript}
+  test ! -e "$TMPDIR/linked-output/depmod-ran"
+  digest_input "$TMPDIR/input" > input-after
+  diff -u input-before input-after
+
+  # An output-owned merged tree must still regenerate maps and concatenate
+  # certificates, replacing the certificate symlink without editing inputs.
+  merged="$TMPDIR/merged-output"
+  moduleDir="$merged/lib/modules/fixture"
+  mkdir -p "$moduleDir/kernel" "$moduleDir/extra" "$TMPDIR/external"
+  printf 'external module\n' > "$TMPDIR/external/external.ko"
+  printf 'external certificate\n' > "$TMPDIR/external/external.ko.cer"
+  ln -s "$TMPDIR/input/lib/modules/fixture/modules.cer" "$moduleDir/modules.cer"
+  ln -s "$TMPDIR/input/lib/modules/fixture/modules.order" "$moduleDir/modules.order"
+  ln -s "$TMPDIR/input/lib/modules/fixture/kernel/builtin.ko" "$moduleDir/kernel/builtin.ko"
+  ln -s "$TMPDIR/external/external.ko" "$moduleDir/extra/external.ko"
+  ln -s "$TMPDIR/external/external.ko.cer" "$moduleDir/extra/external.ko.cer"
+  out="$merged" bash ${fixedScript}
+  test -f "$merged/depmod-ran"
+  test ! -L "$moduleDir/modules.cer"
+  cat "$TMPDIR/input/lib/modules/fixture/modules.cer" "$TMPDIR/external/external.ko.cer" > expected-certificates
+  cmp expected-certificates "$moduleDir/modules.cer"
+  digest_input "$TMPDIR/input" > input-after-merge
+  diff -u input-before input-after-merge
+  grep -Fx 'kernel/builtin.ko:' "$moduleDir/modules.dep"
+  grep -Fx 'extra/external.ko:' "$moduleDir/modules.dep"
+
+  mkdir "$TMPDIR/empty-output"
+  out="$TMPDIR/empty-output" bash ${fixedScript}
+  mkdir -p "$TMPDIR/mixed-output/lib/modules/one" "$TMPDIR/mixed-output/lib/modules/two"
+  if out="$TMPDIR/mixed-output" bash ${fixedScript} > mixed.log 2>&1; then
+    echo 'expected inconsistent kernel versions to fail' >&2
+    exit 1
+  fi
+  grep -F 'inconsistent kernel versions:' mixed.log
+
+  mkdir "$out"
+  cp mixed.log "$out/"
+  touch "$out/passed"
+''
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index aa956b03fb2d..ae07bdb402a5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -18,6 +18,8 @@ let
   inherit (pkgs.lib.strings) toJSON;
 in
 {
+  aggregate-modules = callPackage ./aggregate-modules.nix { };
+
   cc-wrapper =
     let
       pkgNames = (attrNames pkgs);
