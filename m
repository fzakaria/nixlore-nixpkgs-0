From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smlnj: init at 2026.1
Date: Wed, 29 Apr 2026 13:24:18 +0000
Message-ID: <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
In-Reply-To: <514732@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732/commits/cd720d421fbbd4d7fdd37cb501feb4be6fbcb35e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sm/smlnj-legacy/hashes-legacy.json        |  27 +++++
 pkgs/by-name/sm/smlnj-legacy/package.nix      | 109 ++++++++++++++++++
 pkgs/by-name/sm/smlnj-legacy/update-legacy.sh |  60 ++++++++++
 pkgs/development/compilers/smlnj/default.nix  |  96 +++++++++++++++
 .../compilers/smlnj/hashes-legacy.json        |  27 -----
 pkgs/development/compilers/smlnj/legacy.nix   | 109 ------------------
 pkgs/development/compilers/smlnj/llvm.nix     |  50 ++++++++
 .../compilers/smlnj/update-legacy.sh          |  60 ----------
 pkgs/top-level/all-packages.nix               |   3 +-
 9 files changed, 343 insertions(+), 198 deletions(-)
 create mode 100644 pkgs/by-name/sm/smlnj-legacy/hashes-legacy.json
 create mode 100644 pkgs/by-name/sm/smlnj-legacy/package.nix
 create mode 100755 pkgs/by-name/sm/smlnj-legacy/update-legacy.sh
 create mode 100644 pkgs/development/compilers/smlnj/default.nix
 delete mode 100644 pkgs/development/compilers/smlnj/hashes-legacy.json
 delete mode 100644 pkgs/development/compilers/smlnj/legacy.nix
 create mode 100644 pkgs/development/compilers/smlnj/llvm.nix
 delete mode 100755 pkgs/development/compilers/smlnj/update-legacy.sh

diff --git a/pkgs/by-name/sm/smlnj-legacy/hashes-legacy.json b/pkgs/by-name/sm/smlnj-legacy/hashes-legacy.json
new file mode 100644
index 000000000000..0e9a1b551058
--- /dev/null
+++ b/pkgs/by-name/sm/smlnj-legacy/hashes-legacy.json
@@ -0,0 +1,27 @@
+{
+  "boot.amd64-unix.tgz": "sha256-K0wju05JvgQAQ6two9+OksJv/hy6ZS7YA0jNP+LRnGM=",
+  "boot.x86-unix.tgz": "sha256-IHv92S8Te+R5M1RcwfMw548B3HbCk2V5cdAvWJ+usdk=",
+  "config.tgz": "sha256-v0ebpRhlL8GTrAlU5GxyxTVqM8aYD5/La89uVcdzFBg=",
+  "cm.tgz": "sha256-Oufr7JPsZJs4Ycvzg7l3Q10mvA4bHBQnwI2mbJq43b8=",
+  "compiler.tgz": "sha256-s+TCoUIBB2oZUCD9uU+dl1oAT8BmNhESQwfNcNXzZ5Y=",
+  "runtime.tgz": "sha256-IW4Bk6GTri5ZKW0nxC5ho6p6Ft3ak206BqK5RZJ2t5I=",
+  "system.tgz": "sha256-mg69PE3c932D7hVX+/ijoTR8HJXkE+mfptWoNZpXq1Y=",
+  "MLRISC.tgz": "sha256-2U33ZeraqeyY3Kvh2NuymXWo00FSziKPPe/6fTtfdWA=",
+  "smlnj-lib.tgz": "sha256-68nW25FtS5mCk91AJHYAh5ZP2LNL8556pPknxAH6NKo=",
+  "old-basis.tgz": "sha256-sBwAX50UZir4TGiAAYR22A8tXkisN8o6kGiGuMXxw/s=",
+  "ckit.tgz": "sha256-FYb6ICqh8poWDewJ6lhxClK3S2FaYD+yysNhgwHVXZo=",
+  "nlffi.tgz": "sha256-Kcz408GxyGFPh+C3xu5bL2xux4z2MhY/Fk6Lcb2G4ME=",
+  "cml.tgz": "sha256-7+r63cQwe2AuXRPs92wtUiEkxeQDQdkEn5+RK8j2eu4=",
+  "eXene.tgz": "sha256-jEyNeCPP06ULU8fWaxwfYYVHfwRDEh63SzwwhQgFfis=",
+  "ml-lpt.tgz": "sha256-QbE7uExNE5vDdDxOq/ybGWW8YO93FHnmyKOB4Vlhf5g=",
+  "ml-lex.tgz": "sha256-JbE3lYH7mWpzLNWR0DLTiDOOXR2PlcThh6ImWyEO9oY=",
+  "ml-yacc.tgz": "sha256-ED4m5lQPN4ned/HpnPMVUGgsnqIsP8HwbxJRqNXSYzA=",
+  "ml-burg.tgz": "sha256-+aih2ysnlPavDivDeHinz5PKPxaXJ8XwFm7TYUCjOYs=",
+  "pgraph.tgz": "sha256-e+T6QI6J7zVZ6c3eb8J4BYdU7QtroYdpXFxdVADReR8=",
+  "trace-debug-profile.tgz": "sha256-r0X3H+0QjEAECI7HE127Zs/jguce2amSn/ql9pv06F8=",
+  "heap2asm.tgz": "sha256-HiIXN8bNZ1WtQVYICz3jVKpGISpTHcIwSwKBTF8Dbz4=",
+  "smlnj-c.tgz": "sha256-IWjIVlKuqw3eqzOSItJP75VqlgoVYBru2yutUe4F8FQ=",
+  "doc.tgz": "sha256-c6ZFpZVFQ4cz5av8TeSQJVOmg90XuERcrbb5PFzdEuY=",
+  "asdl.tgz": "sha256-OUBWt9G9uUwnni8FJXHNU8EsPRLxVM23y3sFiaVp490=",
+  "version": "110.99.9"
+}
diff --git a/pkgs/by-name/sm/smlnj-legacy/package.nix b/pkgs/by-name/sm/smlnj-legacy/package.nix
new file mode 100644
index 000000000000..c6f11b63185c
--- /dev/null
+++ b/pkgs/by-name/sm/smlnj-legacy/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+let
+  version = "110.99.9";
+
+  arch = if stdenv.hostPlatform.is64bit then "64" else "32";
+
+  hashes = builtins.fromJSON (builtins.readFile ./hashes-legacy.json);
+
+  fetchSource =
+    name:
+    fetchurl {
+      url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/${name}";
+      hash = hashes.${name};
+    };
+
+  bootSource = if stdenv.hostPlatform.is64bit then "boot.amd64-unix.tgz" else "boot.x86-unix.tgz";
+
+  sources = map fetchSource [
+    bootSource
+    "config.tgz"
+    "cm.tgz"
+    "compiler.tgz"
+    "runtime.tgz"
+    "system.tgz"
+    "MLRISC.tgz"
+    "smlnj-lib.tgz"
+    "old-basis.tgz"
+    "ckit.tgz"
+    "nlffi.tgz"
+    "cml.tgz"
+    "eXene.tgz"
+    "ml-lpt.tgz"
+    "ml-lex.tgz"
+    "ml-yacc.tgz"
+    "ml-burg.tgz"
+    "pgraph.tgz"
+    "trace-debug-profile.tgz"
+    "heap2asm.tgz"
+    "smlnj-c.tgz"
+    "doc.tgz"
+    "asdl.tgz"
+  ];
+
+in
+stdenv.mkDerivation {
+  pname = "smlnj";
+  inherit version sources;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  unpackPhase = ''
+    for s in "''${sources[@]}"; do
+      b=$(basename $s)
+      cp $s ''${b#*-}
+    done
+    unpackFile config.tgz
+    mkdir base
+    ./config/unpack $TMP runtime
+  '';
+
+  postPatch = ''
+    sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
+    echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
+  '';
+
+  buildPhase = ''
+    ./config/install.sh -default ${arch}
+  '';
+
+  installPhase = ''
+    mkdir -pv $out
+    cp -rv bin lib $out
+
+    cd $out/bin
+    for i in *; do
+      sed -i "2iSMLNJ_HOME=$out/" $i
+    done
+  '';
+
+  passthru.updateScript = ./update-legacy.sh;
+
+  meta = {
+    description = "Standard ML of New Jersey, a compiler";
+    homepage = "https://smlnj.org";
+    downloadPage = "https://smlnj.org/dist/working/${version}/install.html";
+    changelog = "https://smlnj.org/dist/working/${version}/${version}-README.html";
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      skyesoss
+      thoughtpolice
+    ];
+    mainProgram = "sml";
+    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+  };
+}
diff --git a/pkgs/by-name/sm/smlnj-legacy/update-legacy.sh b/pkgs/by-name/sm/smlnj-legacy/update-legacy.sh
new file mode 100755
index 000000000000..d2863b3749b7
--- /dev/null
+++ b/pkgs/by-name/sm/smlnj-legacy/update-legacy.sh
@@ -0,0 +1,60 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash curl nix-prefetch jq
+# shellcheck shell=bash
+
+set -euo pipefail
+
+dir="$(dirname "$0")"
+url="https://smlnj.cs.uchicago.edu/dist/working/"
+hashfile="$dir/hashes-legacy.json"
+nixfile="$dir/package.nix"
+
+version="$(curl --silent "$url" \
+    | sed -n 's:.*<b>\([0-9]\{3\}\.[0-9.-]\+\)</b>.*:\1:p' \
+    | head -n1)"
+
+echo "Latest SML/NJ release: $version"
+
+if [[ -e "$hashfile" ]]; then
+    old_version="$(jq -r .version "$hashfile")"
+    if [[ $old_version = "$version" ]]; then
+        echo "Package is already up-to-date, skipping"
+        exit 0
+    fi
+    echo "Upgrading from $old_version to $version"
+else
+    echo "Generating hashes for $version"
+fi
+
+files=(
+    boot.amd64-unix.tgz boot.x86-unix.tgz
+    config.tgz cm.tgz compiler.tgz runtime.tgz system.tgz MLRISC.tgz
+    smlnj-lib.tgz old-basis.tgz ckit.tgz nlffi.tgz cml.tgz eXene.tgz ml-lpt.tgz
+    ml-lex.tgz ml-yacc.tgz ml-burg.tgz pgraph.tgz trace-debug-profile.tgz
+    heap2asm.tgz smlnj-c.tgz doc.tgz asdl.tgz
+)
+
+tmpdir="$(mktemp --directory)"
+trap 'rm -rf -- "$tmpdir"' EXIT
+
+declare -a pids=()
+
+for file in "${files[@]}"; do
+    nix-prefetch --silent fetchurl --url "$url/$version/$file" > "$tmpdir/$file" &
+    pids+=($!)
+done
+
+for pid in "${pids[@]}"; do
+    wait "$pid"
+done
+
+printf '{\n' > "$hashfile"
+for file in "${files[@]}"; do
+    printf '  "%s": "%s",\n' "$file" "$(cat "$tmpdir/$file")" >> "$hashfile"
+done
+printf '  "version": "%s"\n' "$version" >> "$hashfile"
+printf '}\n' >> "$hashfile"
+
+sed --in-place 's:version = "[0-9.]\+";:version = "'"$version"'";:' "$nixfile"
+
+echo "Done"
diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
new file mode 100644
index 000000000000..2906d9ca6da9
--- /dev/null
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  fetchurl,
+  automake,
+  autoconf,
+  versionCheckHook,
+}:
+let
+  version = "2026.1";
+  src = fetchFromGitHub {
+    owner = "smlnj";
+    repo = "smlnj";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-n5oWhignhFl8B/cXSO3g/KQXInZqT1A0Mp8GzLeGqNc=";
+  };
+
+  llvm = callPackage ./llvm.nix { inherit src version; };
+
+  bootFile =
+    if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isx86_64 then
+      fetchurl {
+        url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.amd64-unix.tgz";
+        hash = "sha256-caFguKkhFOjgJDtcOcF6YAbzFl2nQYXbtWCjvaBjL6o=";
+      }
+    else if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isAarch64 then
+      fetchurl {
+        url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.arm64-unix.tgz";
+        hash = "sha256-qygH0n163jiwm4CsltPeCCpHqnBxCHKP5O20GZyq1/0=";
+      }
+    else
+      throw "Unsupported host platform: ${stdenv.hostPlatform.config}";
+
+in
+stdenv.mkDerivation {
+  pname = "smlnj";
+  inherit src version;
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  patchPhase = ''
+    runHook prePatch
+
+    unpackFile ${bootFile}
+    mkdir -pv runtime/bin runtime/lib
+    ln -s ${llvm}/bin/llvm-config     runtime/bin/llvm-config
+    ln -s ${llvm}/lib/libCFGCodeGen.a runtime/lib/libCFGCodeGen.a
+
+    runHook postPatch
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export INSTALLDIR=$out
+    mkdir -pv $out
+    ./build.sh
+
+    runHook postBuild
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "@SMLversion";
+  doInstallCheck = true;
+
+  passthru.llvm = llvm;
+
+  meta = {
+    description = "Standard ML of New Jersey, a Standard ML compiler";
+    homepage = "https://smlnj.org";
+    downloadPage = "https://smlnj.org/dist/working/${version}/install.html";
+    changelog = "https://smlnj.org/dist/working/${version}/README.html";
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "sml";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+  };
+}
diff --git a/pkgs/development/compilers/smlnj/hashes-legacy.json b/pkgs/development/compilers/smlnj/hashes-legacy.json
deleted file mode 100644
index 0e9a1b551058..000000000000
--- a/pkgs/development/compilers/smlnj/hashes-legacy.json
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  "boot.amd64-unix.tgz": "sha256-K0wju05JvgQAQ6two9+OksJv/hy6ZS7YA0jNP+LRnGM=",
-  "boot.x86-unix.tgz": "sha256-IHv92S8Te+R5M1RcwfMw548B3HbCk2V5cdAvWJ+usdk=",
-  "config.tgz": "sha256-v0ebpRhlL8GTrAlU5GxyxTVqM8aYD5/La89uVcdzFBg=",
-  "cm.tgz": "sha256-Oufr7JPsZJs4Ycvzg7l3Q10mvA4bHBQnwI2mbJq43b8=",
-  "compiler.tgz": "sha256-s+TCoUIBB2oZUCD9uU+dl1oAT8BmNhESQwfNcNXzZ5Y=",
-  "runtime.tgz": "sha256-IW4Bk6GTri5ZKW0nxC5ho6p6Ft3ak206BqK5RZJ2t5I=",
-  "system.tgz": "sha256-mg69PE3c932D7hVX+/ijoTR8HJXkE+mfptWoNZpXq1Y=",
-  "MLRISC.tgz": "sha256-2U33ZeraqeyY3Kvh2NuymXWo00FSziKPPe/6fTtfdWA=",
-  "smlnj-lib.tgz": "sha256-68nW25FtS5mCk91AJHYAh5ZP2LNL8556pPknxAH6NKo=",
-  "old-basis.tgz": "sha256-sBwAX50UZir4TGiAAYR22A8tXkisN8o6kGiGuMXxw/s=",
-  "ckit.tgz": "sha256-FYb6ICqh8poWDewJ6lhxClK3S2FaYD+yysNhgwHVXZo=",
-  "nlffi.tgz": "sha256-Kcz408GxyGFPh+C3xu5bL2xux4z2MhY/Fk6Lcb2G4ME=",
-  "cml.tgz": "sha256-7+r63cQwe2AuXRPs92wtUiEkxeQDQdkEn5+RK8j2eu4=",
-  "eXene.tgz": "sha256-jEyNeCPP06ULU8fWaxwfYYVHfwRDEh63SzwwhQgFfis=",
-  "ml-lpt.tgz": "sha256-QbE7uExNE5vDdDxOq/ybGWW8YO93FHnmyKOB4Vlhf5g=",
-  "ml-lex.tgz": "sha256-JbE3lYH7mWpzLNWR0DLTiDOOXR2PlcThh6ImWyEO9oY=",
-  "ml-yacc.tgz": "sha256-ED4m5lQPN4ned/HpnPMVUGgsnqIsP8HwbxJRqNXSYzA=",
-  "ml-burg.tgz": "sha256-+aih2ysnlPavDivDeHinz5PKPxaXJ8XwFm7TYUCjOYs=",
-  "pgraph.tgz": "sha256-e+T6QI6J7zVZ6c3eb8J4BYdU7QtroYdpXFxdVADReR8=",
-  "trace-debug-profile.tgz": "sha256-r0X3H+0QjEAECI7HE127Zs/jguce2amSn/ql9pv06F8=",
-  "heap2asm.tgz": "sha256-HiIXN8bNZ1WtQVYICz3jVKpGISpTHcIwSwKBTF8Dbz4=",
-  "smlnj-c.tgz": "sha256-IWjIVlKuqw3eqzOSItJP75VqlgoVYBru2yutUe4F8FQ=",
-  "doc.tgz": "sha256-c6ZFpZVFQ4cz5av8TeSQJVOmg90XuERcrbb5PFzdEuY=",
-  "asdl.tgz": "sha256-OUBWt9G9uUwnni8FJXHNU8EsPRLxVM23y3sFiaVp490=",
-  "version": "110.99.9"
-}
diff --git a/pkgs/development/compilers/smlnj/legacy.nix b/pkgs/development/compilers/smlnj/legacy.nix
deleted file mode 100644
index c6f11b63185c..000000000000
--- a/pkgs/development/compilers/smlnj/legacy.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-let
-  version = "110.99.9";
-
-  arch = if stdenv.hostPlatform.is64bit then "64" else "32";
-
-  hashes = builtins.fromJSON (builtins.readFile ./hashes-legacy.json);
-
-  fetchSource =
-    name:
-    fetchurl {
-      url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/${name}";
-      hash = hashes.${name};
-    };
-
-  bootSource = if stdenv.hostPlatform.is64bit then "boot.amd64-unix.tgz" else "boot.x86-unix.tgz";
-
-  sources = map fetchSource [
-    bootSource
-    "config.tgz"
-    "cm.tgz"
-    "compiler.tgz"
-    "runtime.tgz"
-    "system.tgz"
-    "MLRISC.tgz"
-    "smlnj-lib.tgz"
-    "old-basis.tgz"
-    "ckit.tgz"
-    "nlffi.tgz"
-    "cml.tgz"
-    "eXene.tgz"
-    "ml-lpt.tgz"
-    "ml-lex.tgz"
-    "ml-yacc.tgz"
-    "ml-burg.tgz"
-    "pgraph.tgz"
-    "trace-debug-profile.tgz"
-    "heap2asm.tgz"
-    "smlnj-c.tgz"
-    "doc.tgz"
-    "asdl.tgz"
-  ];
-
-in
-stdenv.mkDerivation {
-  pname = "smlnj";
-  inherit version sources;
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  unpackPhase = ''
-    for s in "''${sources[@]}"; do
-      b=$(basename $s)
-      cp $s ''${b#*-}
-    done
-    unpackFile config.tgz
-    mkdir base
-    ./config/unpack $TMP runtime
-  '';
-
-  postPatch = ''
-    sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
-    echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
-  '';
-
-  buildPhase = ''
-    ./config/install.sh -default ${arch}
-  '';
-
-  installPhase = ''
-    mkdir -pv $out
-    cp -rv bin lib $out
-
-    cd $out/bin
-    for i in *; do
-      sed -i "2iSMLNJ_HOME=$out/" $i
-    done
-  '';
-
-  passthru.updateScript = ./update-legacy.sh;
-
-  meta = {
-    description = "Standard ML of New Jersey, a compiler";
-    homepage = "https://smlnj.org";
-    downloadPage = "https://smlnj.org/dist/working/${version}/install.html";
-    changelog = "https://smlnj.org/dist/working/${version}/${version}-README.html";
-    license = lib.licenses.bsd3;
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode
-    ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-      "aarch64-darwin"
-    ];
-    maintainers = with lib.maintainers; [
-      skyesoss
-      thoughtpolice
-    ];
-    mainProgram = "sml";
-    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
-  };
-}
diff --git a/pkgs/development/compilers/smlnj/llvm.nix b/pkgs/development/compilers/smlnj/llvm.nix
new file mode 100644
index 000000000000..f07c9391e614
--- /dev/null
+++ b/pkgs/development/compilers/smlnj/llvm.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  git,
+  python3,
+  ninja,
+  src,
+  version,
+}:
+let
+  targets =
+    lib.optional stdenv.targetPlatform.isx86_64 "X86"
+    ++ lib.optional stdenv.targetPlatform.isAarch64 "AArch64";
+in
+stdenv.mkDerivation {
+  pname = "smlnj-llvm";
+  inherit src version;
+  sourceRoot = "${src.name}/runtime/llvm21";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    git
+    python3
+    ninja
+  ];
+
+  cmakeFlags = [
+    "--preset=smlnj-llvm-release"
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" (lib.concatStringsSep ";" targets))
+    (lib.cmakeBool "LLVM_ENABLE_DUMP" true)
+  ];
+
+  meta = {
+    description = "Custom LLVM for Standard ML of New Jersey";
+    homepage = "https://smlnj.org";
+    license = lib.licenses.bsd3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      skyesoss
+    ];
+  };
+}
diff --git a/pkgs/development/compilers/smlnj/update-legacy.sh b/pkgs/development/compilers/smlnj/update-legacy.sh
deleted file mode 100755
index 8c3053320c30..000000000000
--- a/pkgs/development/compilers/smlnj/update-legacy.sh
+++ /dev/null
@@ -1,60 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p bash curl nix-prefetch jq
-# shellcheck shell=bash
-
-set -euo pipefail
-
-dir="$(dirname "$0")"
-url="https://smlnj.cs.uchicago.edu/dist/working/"
-hashfile="$dir/hashes-legacy.json"
-nixfile="$dir/legacy.nix"
-
-version="$(curl --silent "$url" \
-    | sed -n 's:.*<b>\([0-9]\{3\}\.[0-9.-]\+\)</b>.*:\1:p' \
-    | head -n1)"
-
-echo "Latest SML/NJ release: $version"
-
-if [[ -e "$hashfile" ]]; then
-    old_version="$(jq -r .version "$hashfile")"
-    if [[ $old_version = "$version" ]]; then
-        echo "Package is already up-to-date, skipping"
-        exit 0
-    fi
-    echo "Upgrading from $old_version to $version"
-else
-    echo "Generating hashes for $version"
-fi
-
-files=(
-    boot.amd64-unix.tgz boot.x86-unix.tgz
-    config.tgz cm.tgz compiler.tgz runtime.tgz system.tgz MLRISC.tgz
-    smlnj-lib.tgz old-basis.tgz ckit.tgz nlffi.tgz cml.tgz eXene.tgz ml-lpt.tgz
-    ml-lex.tgz ml-yacc.tgz ml-burg.tgz pgraph.tgz trace-debug-profile.tgz
-    heap2asm.tgz smlnj-c.tgz doc.tgz asdl.tgz
-)
-
-tmpdir="$(mktemp --directory)"
-trap 'rm -rf -- "$tmpdir"' EXIT
-
-declare -a pids=()
-
-for file in "${files[@]}"; do
-    nix-prefetch --silent fetchurl --url "$url/$version/$file" > "$tmpdir/$file" &
-    pids+=($!)
-done
-
-for pid in "${pids[@]}"; do
-    wait "$pid"
-done
-
-printf '{\n' > "$hashfile"
-for file in "${files[@]}"; do
-    printf '  "%s": "%s",\n' "$file" "$(cat "$tmpdir/$file")" >> "$hashfile"
-done
-printf '  "version": "%s"\n' "$version" >> "$hashfile"
-printf '}\n' >> "$hashfile"
-
-sed --in-place 's:version = "[0-9.]\+";:version = "'"$version"'";:' "$nixfile"
-
-echo "Done"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85e9d76d700d..08435f876070 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4108,8 +4108,7 @@ with pkgs;
 
   # smlnjBootstrap should be redundant, now that smlnj works on Darwin natively
   smlnjBootstrap = callPackage ../development/compilers/smlnj/bootstrap.nix { };
-  smlnj = callPackage ../development/compilers/smlnj/legacy.nix { };
-  smlnj-legacy = callPackage ../development/compilers/smlnj/legacy.nix { };
+  smlnj = callPackage ../development/compilers/smlnj { };
 
   squeak = callPackage ../development/compilers/squeak {
     stdenv = clangStdenv;
