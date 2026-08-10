From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libindicator-gtk2: drop
Date: Mon, 10 Aug 2026 20:34:31 +0000
Message-ID: <551259.patch.c9cb601b6eb3@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/c9cb601b6eb38c7db02e09b4cc57abd0de178187
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libindicator-gtk2 provides compatibility for GTK 2 applications, and is
mostly unused in Nixpkgs. since GTK 2 is long deprecated and being
removed from Nixpkgs, we remove this as well.

libindicator and libindicator-gtk3 continue to be fully identical, and
it may be worth a cleanup later to fully unify them and make one an
alias proper.
---
 pkgs/by-name/li/libindicator/package.nix | 8 +++-----
 pkgs/top-level/aliases.nix               | 1 +
 pkgs/top-level/all-packages.nix          | 3 +--
 3 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libindicator/package.nix b/pkgs/by-name/li/libindicator/package.nix
index f24418f297c0..ec3663eed1c9 100644
--- a/pkgs/by-name/li/libindicator/package.nix
+++ b/pkgs/by-name/li/libindicator/package.nix
@@ -5,13 +5,11 @@
   file,
   pkg-config,
   glib,
-  gtkVersion ? "3",
-  gtk2,
   gtk3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "libindicator-gtk${gtkVersion}";
+  pname = "libindicator-gtk3";
   version = "12.10.1";
 
   src = fetchurl {
@@ -26,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
-  buildInputs = [ (if gtkVersion == "2" then gtk2 else gtk3) ];
+  buildInputs = [ gtk3 ];
 
   postPatch = ''
     substituteInPlace configure \
@@ -41,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     "CFLAGS=-Wno-error"
     "--sysconfdir=/etc"
     "--localstatedir=/var"
-    "--with-gtk=${gtkVersion}"
+    "--with-gtk=3"
   ];
 
   installFlags = [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71fb82c6bb8a..8f5ec589366e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1295,6 +1295,7 @@ mapAliases {
   libHX = libhx; # Added 2026-02-08
   libICE = libice; # Added 2026-02-04
   libiconv-darwin = throw "'libiconv-darwin' has been renamed to/replaced by 'darwin.libiconv'"; # Converted to throw 2025-10-27
+  libindicator-gtk2 = throw "'libindicator-gtk2' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-10
   libixp_hg = throw "'libixp_hg' has been renamed to/replaced by 'libixp'"; # Converted to throw 2025-10-27
   libkkc = throw "'libkkc' has been removed due to lack of maintenance. Consider using anthy instead"; # Added 2025-08-28
   libkkc-data = throw "'libkkc-data' has been removed as it depended on libkkc which was removed"; # Added 2025-08-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96e4e714e205..e1f4bca9a982 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5972,8 +5972,7 @@ with pkgs;
     genPosixLockObjOnly = true;
   };
 
-  libindicator-gtk2 = libindicator.override { gtkVersion = "2"; };
-  libindicator-gtk3 = libindicator.override { gtkVersion = "3"; };
+  libindicator-gtk3 = libindicator;
   inherit (callPackage ../development/libraries/libliftoff { }) libliftoff_0_4 libliftoff_0_5;
   libliftoff = libliftoff_0_5;
 
