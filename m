From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] busybox: modernize derivation
Date: Mon, 20 Apr 2026 20:02:47 +0000
Message-ID: <511853.patch.7c0cc43fca4a@nixpkgs.nixlore.dev>
In-Reply-To: <511853@nixpkgs.nixlore.dev>
References: <511853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511853/commits/7c0cc43fca4adb6214c3a0605a08abb02e12028a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/busybox/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
index b491b8ea84f2..a5afbcb92b2c 100644
--- a/pkgs/by-name/bu/busybox/package.nix
+++ b/pkgs/by-name/bu/busybox/package.nix
@@ -65,20 +65,18 @@ let
       overrideCC stdenv buildPackages.llvmPackages.clangNoLibcxx
     else
       stdenv;
-
-  pname = "busybox";
-  version = "1.37.0";
 in
 
 stdenv'.mkDerivation (finalAttrs: {
-  inherit pname version;
+  pname = "busybox";
+  version = "1.37.0";
 
   # Note to whoever is updating busybox: please verify that:
   # nix-build pkgs/stdenv/linux/make-bootstrap-tools.nix -A test
   # still builds after the update.
   src = fetchurl {
-    url = "https://busybox.net/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-MxHf8y50ZJn03w1d8E1+s5Y4LX4Qi7klDntRm4NwQ6Q=";
+    url = "https://busybox.net/downloads/busybox-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-MxHf8y50ZJn03w1d8E1+s5Y4LX4Qi7klDntRm4NwQ6Q=";
   };
 
   hardeningDisable = [
@@ -303,6 +301,6 @@ stdenv'.mkDerivation (finalAttrs: {
     teams = [ lib.teams.security-review ];
     platforms = lib.platforms.linux;
     priority = 15; # below systemd (halt, init, poweroff, reboot) and coreutils
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "busybox" version;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "busybox" finalAttrs.version;
   };
 })
