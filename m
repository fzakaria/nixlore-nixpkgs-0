From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: fix overrideAttrs not behaving as expected
Date: Fri, 07 Nov 2025 15:13:45 +0000
Message-ID: <459488.patch.fe848c33f13e@nixpkgs.nixlore.dev>
In-Reply-To: <459488@nixpkgs.nixlore.dev>
References: <459488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459488/commits/fe848c33f13e763cfa8b68420771aa12e0f44ae8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 931888bae65d..cca3189fb0b0 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -29,7 +29,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  inherit (bluez-headers) version src;
+  inherit (bluez-headers) version;
+
+  # Do not break overrideAttrs on this package
+  inherit
+    (bluez-headers.overrideAttrs (_: {
+      inherit (finalAttrs) version;
+      __intentionallyOverridingVersion = true;
+    }))
+    src
+    ;
 
   patches = [
     (fetchurl {
