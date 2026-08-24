From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolespec: 20161104 -> 0.3.2
Date: Mon, 24 Aug 2026 20:36:39 +0000
Message-ID: <556199.patch.c52a124fdab8@nixpkgs.nixlore.dev>
In-Reply-To: <556199@nixpkgs.nixlore.dev>
References: <556199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556199/commits/c52a124fdab8df7b176d8f75b0cadf10cc755a74
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolespec/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ro/rolespec/package.nix b/pkgs/by-name/ro/rolespec/package.nix
index 946c26d67008..54327366acb7 100644
--- a/pkgs/by-name/ro/rolespec/package.nix
+++ b/pkgs/by-name/ro/rolespec/package.nix
@@ -5,15 +5,15 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rolespec";
-  version = "20161104";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "nickjj";
     repo = "rolespec";
-    rev = "d9ee530cd709168882059776c482fc37f46cb743";
-    sha256 = "1jkidw6aqr0zfqwmcvlpi9qa140z2pxcfsd43xm5ikx6jcwjdrzl";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-9t7aDfRYb5zJ+POnhx0BmsTVyWGRJwEzcsbJhdOvOBU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -46,7 +46,10 @@ stdenv.mkDerivation {
     '';
     downloadPage = "https://github.com/nickjj/rolespec";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.dochang ];
+    maintainers = [
+      lib.maintainers.dochang
+      lib.maintainers.lukas-sgx
+    ];
     platforms = lib.platforms.unix;
   };
-}
+})
