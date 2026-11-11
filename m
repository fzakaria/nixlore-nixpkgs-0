From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-hookshot: 7.6.0 -> 7.6.1
Date: Wed, 11 Nov 2026 13:08:53 +0000
Message-ID: <586707.patch.a79fac063406@nixpkgs.nixlore.dev>
In-Reply-To: <586707@nixpkgs.nixlore.dev>
References: <586707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586707/commits/a79fac063406a850afb71e19b4955be08bd0fd4a
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-hookshot/releases/tag/7.6.1

It also fixes a build failure due to a missing rust dependency.
---
 pkgs/by-name/ma/matrix-hookshot/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/package.nix b/pkgs/by-name/ma/matrix-hookshot/package.nix
index 59f1c118a70b..2d33aa12db54 100644
--- a/pkgs/by-name/ma/matrix-hookshot/package.nix
+++ b/pkgs/by-name/ma/matrix-hookshot/package.nix
@@ -10,6 +10,7 @@
   pnpm_11,
   rustPlatform,
   rustc,
+  aws-lc,
   napi-rs-cli,
   pkg-config,
   nodejs,
@@ -22,20 +23,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "matrix-hookshot";
-  version = "7.6.0";
+  version = "7.6.1";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "matrix-hookshot";
     tag = finalAttrs.version;
-    hash = "sha256-8kWmVgtw1l1HckfWS4sukQs8KFJced2zTVhKlR/9qP8=";
+    hash = "sha256-IfA7neI5rbFcF0kyzl51ThaFpMYebhcDE267sWi/Ufs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-HOeKyzk+EIPdlVuJ6wbgtWT4YEGv9IQZYSo0L7fH23I=";
+    hash = "sha256-6wgy/Bdex30y9RG3bObboWMe9OSx32YMd8WOFeGpfog=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -43,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Sxsb/VYNBBJLeEJr62Q6hSnn2Ofn47hxFs/nvesbDEw=";
   };
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
