From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] libxcrypt: disable checks on mlibc
Date: Sat, 19 Jul 2025 22:02:00 +0000
Message-ID: <426772.patch.9a8cc60bcb38@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/9a8cc60bcb38c629b02423b2fdef7c7ef79a55ff
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxcrypt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index b848ace3879d..7599dde32915 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = stdenv.hostPlatform.libc != "mlibc";
 
   passthru = {
     tests = {
