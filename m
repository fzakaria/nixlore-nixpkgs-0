From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] authenticodeCheckHook: init
Date: Wed, 05 Aug 2026 02:31:58 +0000
Message-ID: <549373.patch.49b0b89ecc65@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/49b0b89ecc653f0bf1e5dd8d36b5606c9ce335a6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/authenticodeCheckHook/package.nix      | 19 +++++++++
 .../au/authenticodeCheckHook/setup-hook.bash  | 41 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/au/authenticodeCheckHook/package.nix
 create mode 100644 pkgs/by-name/au/authenticodeCheckHook/setup-hook.bash

diff --git a/pkgs/by-name/au/authenticodeCheckHook/package.nix b/pkgs/by-name/au/authenticodeCheckHook/package.nix
new file mode 100644
index 000000000000..caf2a3ba2fad
--- /dev/null
+++ b/pkgs/by-name/au/authenticodeCheckHook/package.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  makeSetupHook,
+  pesign,
+}:
+
+makeSetupHook {
+  name = "authenticode-check-hook";
+
+  substitutions = {
+    pesigcheck = lib.getExe' pesign "pesigcheck";
+  };
+
+  meta = {
+    description = "Setup hook for verifying Authenticode signatures";
+    inherit (pesign.meta) platforms;
+    teams = [ lib.teams.boot-security ];
+  };
+} ./setup-hook.bash
diff --git a/pkgs/by-name/au/authenticodeCheckHook/setup-hook.bash b/pkgs/by-name/au/authenticodeCheckHook/setup-hook.bash
new file mode 100644
index 000000000000..ea333f89b2cc
--- /dev/null
+++ b/pkgs/by-name/au/authenticodeCheckHook/setup-hook.bash
@@ -0,0 +1,41 @@
+isPE() {
+  local fd
+  local magic
+  exec {fd}< "$1"
+  LANG=C read -r -n 2 -u "$fd" magic
+  exec {fd}<&-
+  if [[ $magic == MZ ]]; then
+    # Let’s just assume this isn’t a DOS executable…
+    return 0
+  else
+    return 1
+  fi
+}
+
+authenticodeCheckHook() {
+  local excludeFlags=()
+  for pattern in "${authenticodeCheckExclude[@]}"; do
+    excludeFlags+=(
+      -a '!' '(' -name "$pattern" -o -wholename "$prefix/$pattern" ')'
+    )
+  done
+
+  local checked=
+
+  while read -rd '' file; do
+    if isPE "$file"; then
+      checked=1
+      "@pesigcheck@" \
+        --no-system-db=0 \
+        --certfile="$authenticodeCertificate" \
+        --in="$file"
+    fi
+  done < <(find -L -- "$prefix" -type f "${excludeFlags[@]}" -print0)
+
+  if [[ -z $checked ]]; then
+    nixErrorLog 'no PE files found'
+    exit 1
+  fi
+}
+
+fixupOutputHooks+=(authenticodeCheckHook)
