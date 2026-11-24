From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweisapp: 2.6.2 -> 2.6.3
Date: Tue, 24 Nov 2026 22:22:42 +0000
Message-ID: <592718.patch.bba2e45aceaf@nixpkgs.nixlore.dev>
In-Reply-To: <592718@nixpkgs.nixlore.dev>
References: <592718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592718/commits/bba2e45aceaf524e78799c6468e8fc57c179e559
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/ausweisapp/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/au/ausweisapp/package.nix b/pkgs/by-name/au/ausweisapp/package.nix
index 16f83bb571b7..d3dc1f87a924 100644
--- a/pkgs/by-name/au/ausweisapp/package.nix
+++ b/pkgs/by-name/au/ausweisapp/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
-  version = "2.6.2";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp";
     rev = finalAttrs.version;
-    hash = "sha256-arJECA7SjVfXQLptpZOjLPeMR5t9/3jWByLMgAUUpu8=";
+    hash = "sha256-yNFQHI/Xua/KaJTxXQWTS4LaW4iA0LnIoCK+eyEWuuk=";
   };
 
   postPatch = ''
@@ -33,12 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
-  # The build scripts copy the entire translations directory from Qt
-  # which ends up being read-only because it's in the store.
-  preBuild = ''
-    chmod +w resources/translations
-  '';
-
   buildInputs = [
     llhttp
     pcsclite
@@ -51,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.LANG = "C.UTF-8";
 
+  postInstall = ''
+    mv "$out/share/AusweisApp/AusweisApp/AusweisApp.rcc" "$out/share/AusweisApp/"
+    rmdir "$out/share/AusweisApp/AusweisApp"
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
