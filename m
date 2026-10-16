From: "kunkka19xx" <nobita079x@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lookapp: add update script
Date: Fri, 16 Oct 2026 07:34:07 +0000
Message-ID: <574744.patch.29c50be9cc40@nixpkgs.nixlore.dev>
In-Reply-To: <574744@nixpkgs.nixlore.dev>
References: <574744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574744/commits/29c50be9cc40a38c82cfe27fddd5eaa0ecf63966
X-GitHub-Login: kunkka19xx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix |  5 +++--
 pkgs/by-name/lo/lookapp/update.sh   | 14 ++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/lo/lookapp/update.sh

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
index 654e17fc8447..dc2175d342f0 100644
--- a/pkgs/by-name/lo/lookapp/package.nix
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   fetchurl,
   unzip,
-  nix-update-script,
   pkg-config,
   makeBinaryWrapper,
   libxkbcommon,
@@ -116,7 +115,7 @@ let
         }
     '';
 
-    passthru.updateScript = nix-update-script { };
+    passthru.updateScript = ./update.sh;
 
     meta = meta // {
       platforms = lib.platforms.linux;
@@ -156,6 +155,8 @@ let
       runHook postInstall
     '';
 
+    passthru.updateScript = ./update.sh;
+
     meta = meta // {
       platforms = [ "aarch64-darwin" ];
       sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
diff --git a/pkgs/by-name/lo/lookapp/update.sh b/pkgs/by-name/lo/lookapp/update.sh
new file mode 100755
index 000000000000..e1851b9c7285
--- /dev/null
+++ b/pkgs/by-name/lo/lookapp/update.sh
@@ -0,0 +1,14 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update common-updater-scripts nix jq
+
+set -euo pipefail
+
+# Linux: version, source hash and cargoHash.
+nix-update lookapp
+
+# Darwin ships as a signed zip. That fetchurl derivation cannot be built from
+# a Linux updater, so hash the file directly.
+version=$(nix-instantiate --eval --strict -E 'with import ./. {}; lookapp.version' | tr -d '"')
+url=$(nix-instantiate --eval --strict --system aarch64-darwin -E 'with import ./. {}; lookapp.src.url' | tr -d '"')
+hash=$(nix store prefetch-file --json "$url" | jq -r .hash)
+update-source-version lookapp "$version" "$hash" --system=aarch64-darwin --ignore-same-version
