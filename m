From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-editor: 0.5.2 -> 0.6.0
Date: Sun, 04 Oct 2026 14:22:41 +0000
Message-ID: <570158.patch.5e3fb243cd4b@nixpkgs.nixlore.dev>
In-Reply-To: <570158@nixpkgs.nixlore.dev>
References: <570158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570158/commits/5e3fb243cd4b7c3312a205fea678de18a2a60b7e
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tikz-editor/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index 070da38a7afd..d43b48f7d047 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tikz-editor";
-  version = "0.5.2";
+  version = "0.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -23,18 +23,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DominikPeters";
     repo = "tikz-editor";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-6aTxRLENjFb0UzHsRS50oVvnremmhS+wesLNy0KCKQo=";
+    hash = "sha256-uhdATteczoelvZtyClVa48PINf5FUkAhTcQPADkhIeY=";
   };
 
+  cargoRoot = "apps/desktop/src-tauri";
+  cargoHash = "sha256-tIhjljsgDkVHvUKpPAjZUQvmEWNopE/NXjbcIt9LBv4=";
+
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-sWOlLLs83AKPW+e79+4wiC3INERZVaKKTb/MJOj7Gt0=";
+    hash = "sha256-dUrnaZ5nVJTHbA5mkigAsa7xhuAnOV8gO3GqqJFQBJQ=";
   };
 
-  cargoRoot = "apps/desktop/src-tauri";
-  cargoHash = "sha256-Mf06pOdUiex+JJumA8tlK2mPJSR7usGHQJ3EGR3dDnM=";
-
   preBuild = ''
     patchShebangs --build apps/desktop/node_modules
     buildAndTestSubdir=$cargoRoot
