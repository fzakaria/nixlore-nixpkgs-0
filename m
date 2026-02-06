From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] previewqt: 4.0 -> 5.0
Date: Fri, 06 Feb 2026 12:38:28 +0000
Message-ID: <487608.patch.8d50e7c190ad@nixpkgs.nixlore.dev>
In-Reply-To: <487608@nixpkgs.nixlore.dev>
References: <487608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487608/commits/8d50e7c190ad338c6dd4d13fa5a5e8255762623d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/previewqt/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
index ce17ed00c8b3..a167d85ead6a 100644
--- a/pkgs/by-name/pr/previewqt/package.nix
+++ b/pkgs/by-name/pr/previewqt/package.nix
@@ -10,6 +10,8 @@
   mpv,
   pkg-config,
   qt6Packages,
+  withSyntaxHighlighting ? stdenv.hostPlatform.isLinux,
+  kdePackages,
   resvg,
   stdenv,
   vips,
@@ -17,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "previewqt";
-  version = "4.0";
+  version = "5.0";
 
   src = fetchFromGitLab {
     owner = "lspies";
     repo = "previewqt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wzMo5igLTVxUo3E8X2mRbOTuhW3CS4fISgVntgPbZlY=";
+    hash = "sha256-OvLJWuLrd7A9px0fF2pRN5frLF4Q5PCG/PxKjdLmC/g=";
   };
 
   nativeBuildInputs = [
@@ -49,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtsvg
     qt6Packages.qttools
     qt6Packages.qtwebengine
+  ]
+  ++ lib.optionals withSyntaxHighlighting [
+    kdePackages.syntax-highlighting
   ];
 
   strictDeps = true;
@@ -56,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "WITH_DEVIL" false)
     (lib.cmakeBool "WITH_FREEIMAGE" false)
+    (lib.cmakeBool "WITH_KF6SYNTAXHIGHLIGHT" withSyntaxHighlighting)
+    (lib.cmakeBool "WITH_ADAPTSOURCE" (!withSyntaxHighlighting))
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
