From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl_433: 25.02 -> 25.11
Date: Sun, 14 Dec 2025 21:10:39 +0000
Message-ID: <470846.patch.8188448ba748@nixpkgs.nixlore.dev>
In-Reply-To: <470846@nixpkgs.nixlore.dev>
References: <470846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470846/commits/8188448ba7482f3f70af7a5b01c49f547d9f1f1c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl_433/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rt/rtl_433/package.nix b/pkgs/by-name/rt/rtl_433/package.nix
index 8d0d40dddacb..0f41d4cc03d8 100644
--- a/pkgs/by-name/rt/rtl_433/package.nix
+++ b/pkgs/by-name/rt/rtl_433/package.nix
@@ -10,14 +10,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "25.02";
+  version = "25.12";
   pname = "rtl_433";
 
   src = fetchFromGitHub {
     owner = "merbanan";
     repo = "rtl_433";
     rev = version;
-    hash = "sha256-S0jtcgbpS2NOezZJ0uq1pVj0nsa82F0NRmQD9glILz4=";
+    hash = "sha256-VDNXLx6OUBQkflKFHp1LP8N5g15o6vYg3P9XWgIoYIg=";
   };
 
   nativeBuildInputs = [
@@ -33,12 +33,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  postPatch = ''
-    substituteInPlace ./CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.6)" \
-      "cmake_minimum_required(VERSION 2.6...3.10)"
-  '';
-
   meta = {
     description = "Decode traffic from devices that broadcast on 433.9 MHz, 868 MHz, 315 MHz, 345 MHz and 915 MHz";
     homepage = "https://github.com/merbanan/rtl_433";
