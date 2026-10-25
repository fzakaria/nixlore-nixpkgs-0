From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ironbar: install systemd user service
Date: Sun, 25 Oct 2026 16:45:20 +0000
Message-ID: <578887.patch.e1671bcdb5db@nixpkgs.nixlore.dev>
In-Reply-To: <578887@nixpkgs.nixlore.dev>
References: <578887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578887/commits/e1671bcdb5db53cf3ef3d2ce2ae1a8031ff175c8
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironbar/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
index 16ee62131ad8..f8ce5c82b462 100644
--- a/pkgs/by-name/ir/ironbar/package.nix
+++ b/pkgs/by-name/ir/ironbar/package.nix
@@ -30,14 +30,14 @@
 let
   hasFeature = f: features == [ ] || builtins.elem f features;
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ironbar";
   version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "JakeStanger";
     repo = "ironbar";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-JBUpT7eJTRXUe5xLmzDr/MnoFgqyp9LjfI9aY0tWqsg=";
   };
 
@@ -73,6 +73,15 @@ rustPlatform.buildRustPackage rec {
 
   runtimeDeps = [ luajitPackages.lgi ];
 
+  postPatch = ''
+    substituteInPlace ironbar.service \
+      --replace-fail '/usr/bin/ironbar' "$out/bin/ironbar"
+  '';
+
+  postInstall = ''
+    install -Dm644 ironbar.service "$out/lib/systemd/user/ironbar.service"
+  '';
+
   buildNoDefaultFeatures = features != [ ];
   buildFeatures = features;
 
@@ -93,7 +102,7 @@ rustPlatform.buildRustPackage rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      ${gappsWrapperArgs}
+      ${finalAttrs.gappsWrapperArgs}
     )
   '';
 
@@ -109,4 +118,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "ironbar";
   };
-}
+})
