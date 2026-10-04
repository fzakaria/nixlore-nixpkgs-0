From: "Colin King" <colin@hakuj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shen-sbcl: 41.2 -> 42
Date: Sun, 04 Oct 2026 21:54:18 +0000
Message-ID: <570298.patch.81c326d38862@nixpkgs.nixlore.dev>
In-Reply-To: <570298@nixpkgs.nixlore.dev>
References: <570298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570298/commits/81c326d3886206ce6b0e91f0a5f762553f448153
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `shen-sbcl` to version 42 and adds a custom updateScript to
automate this process in the future.
---
 pkgs/by-name/sh/shen-sbcl/package.nix | 32 +++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
index 5364cabe1b2d..91b0649fa573 100644
--- a/pkgs/by-name/sh/shen-sbcl/package.nix
+++ b/pkgs/by-name/sh/shen-sbcl/package.nix
@@ -3,6 +3,8 @@
   stdenvNoCC,
   fetchzip,
   sbcl,
+  writeScript,
+
   installStandardLibrary ? true,
   installConcurrency ? true,
   installThorn ? true,
@@ -10,11 +12,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shen-sbcl";
-  version = "41.2";
+  version = "42";
 
   src = fetchzip {
     url = "https://shenlanguage.org/Download/S${finalAttrs.version}.zip";
-    hash = "sha256-hgO/g0XefSXn5pjiV5LzGmoZ8nsqmZcyZpK6nbcE0es=";
+    hash = "sha256-XyMkfqn5GS/92gJXYmHujf16XfRrIyNEJ3eENCm0PBI=";
   };
 
   nativeBuildInputs = [ sbcl ];
@@ -52,6 +54,32 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail '(y-or-n? "install Logic Lab?")' '${lib.boolToString installLogicLab}'
   '';
 
+  passthru.updateScript = writeScript "update-shen-sbcl" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl pcre2 coreutils common-updater-scripts
+
+    set -eu -o pipefail
+
+    version="$(
+      curl -fsSL https://shenlanguage.org/download.html \
+        | pcre2grep -o1 'S([0-9]+(?:\.[0-9]+)*)\.zip' \
+        | sort -V \
+        | tail -n1
+    )"
+
+    if [[ -z "$version" ]]; then
+      echo "Could not determine latest Shen version" >&2
+      exit 1
+    fi
+
+    if [[ "$version" == "$UPDATE_NIX_OLD_VERSION" ]]; then
+      echo "shen-sbcl is already at version $version"
+      exit 0
+    fi
+
+    update-source-version "$UPDATE_NIX_ATTR_PATH" "$version"
+  '';
+
   meta = {
     homepage = "https://shenlanguage.org";
     description = "Port of Shen running on Steel Bank Common Lisp";
