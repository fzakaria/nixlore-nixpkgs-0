From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] android-udev-rules: move usage to longDescription
Date: Mon, 04 Aug 2025 21:50:59 +0000
Message-ID: <431037.patch.7bbdfa8c74d2@nixpkgs.nixlore.dev>
In-Reply-To: <431037@nixpkgs.nixlore.dev>
References: <431037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431037/commits/7bbdfa8c74d2ea67e9c3813fde2c3b738e8e9722
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-udev-rules/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/android-udev-rules/package.nix b/pkgs/by-name/an/android-udev-rules/package.nix
index cd8ea374e53f..0feccf16cc1f 100644
--- a/pkgs/by-name/an/android-udev-rules/package.nix
+++ b/pkgs/by-name/an/android-udev-rules/package.nix
@@ -4,11 +4,6 @@
   fetchFromGitHub,
   udevCheckHook,
 }:
-
-## Usage
-# In NixOS, simply add this package to services.udev.packages:
-#   services.udev.packages = [ pkgs.android-udev-rules ];
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "android-udev-rules";
   version = "20250525";
@@ -34,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/M0Rf30/android-udev-rules";
     description = "Android udev rules list aimed to be the most comprehensive on the net";
+    longDescription = ''
+      Android udev rules list aimed to be the most comprehensive on the net.
+      To use on NixOS, simply add this package to services.udev.packages:
+      ```nix
+      services.udev.packages = [ pkgs.android-udev-rules ];
+      ```
+    '';
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.abbradar ];
