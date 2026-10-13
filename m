From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxhash: 0.8.3 -> 0.8.4
Date: Tue, 13 Oct 2026 23:13:23 +0000
Message-ID: <573820.patch.f7858d10d773@nixpkgs.nixlore.dev>
In-Reply-To: <573820@nixpkgs.nixlore.dev>
References: <573820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573820/commits/f7858d10d7739e9eb896a0c8bc43ac83a03250a3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxhash/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xx/xxhash/package.nix b/pkgs/by-name/xx/xxhash/package.nix
index 533f638305f6..90d7c182fcad 100644
--- a/pkgs/by-name/xx/xxhash/package.nix
+++ b/pkgs/by-name/xx/xxhash/package.nix
@@ -7,23 +7,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xxhash";
-  version = "0.8.3";
+  version = "0.8.4";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Cyan4973";
     repo = "xxHash";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-h6kohM+NxvQ89R9NEXZcYBG2wPOuB4mcyPfofKrx9wQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YbWK23lU2/DiKQFPWioMHLgEt8vBtDpjBakT9ds3XpI=";
   };
 
   nativeBuildInputs = [
     cmake
   ];
 
-  # Using unofficial CMake build script to install CMake module files.
-  cmakeDir = "../cmake_unofficial";
+  cmakeDir = "../build/cmake";
 
   meta = {
     description = "Extremely fast hash algorithm";
@@ -35,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       endian).
     '';
     homepage = "https://github.com/Cyan4973/xxHash";
+    changelog = "https://github.com/Cyan4973/xxHash/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       bsd2
       gpl2Plus
