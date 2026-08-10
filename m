From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libindicator-gtk3: make alias for libindicator
Date: Mon, 10 Aug 2026 20:34:33 +0000
Message-ID: <551259.patch.ae886bea1aa7@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/ae886bea1aa73a6b75275b9795c8e2c9cfca2f02
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/indicator-application-gtk3/package.nix   | 4 ++--
 pkgs/by-name/li/libappindicator/package.nix              | 4 ++--
 pkgs/by-name/li/libindicator/package.nix                 | 2 +-
 pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix | 4 ++--
 pkgs/top-level/aliases.nix                               | 1 +
 pkgs/top-level/all-packages.nix                          | 1 -
 6 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/in/indicator-application-gtk3/package.nix b/pkgs/by-name/in/indicator-application-gtk3/package.nix
index 447d01713dda..47714b03fb73 100644
--- a/pkgs/by-name/in/indicator-application-gtk3/package.nix
+++ b/pkgs/by-name/in/indicator-application-gtk3/package.nix
@@ -9,7 +9,7 @@
   dbus-glib,
   json-glib,
   gtk3,
-  libindicator-gtk3,
+  libindicator,
   libdbusmenu-gtk3,
   libappindicator-gtk3,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     json-glib
     systemd
     gtk3
-    libindicator-gtk3
+    libindicator
     libdbusmenu-gtk3
     libappindicator-gtk3
   ];
diff --git a/pkgs/by-name/li/libappindicator/package.nix b/pkgs/by-name/li/libappindicator/package.nix
index aee6340705ac..d4b6059d6b08 100644
--- a/pkgs/by-name/li/libappindicator/package.nix
+++ b/pkgs/by-name/li/libappindicator/package.nix
@@ -7,7 +7,7 @@
   glib,
   dbus-glib,
   gtk3,
-  libindicator-gtk3,
+  libindicator,
   libdbusmenu-gtk3,
   gtk-doc,
   vala,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     dbus-glib
-    libindicator-gtk3
+    libindicator
   ]
   ++ lib.optionals monoSupport [
     mono
diff --git a/pkgs/by-name/li/libindicator/package.nix b/pkgs/by-name/li/libindicator/package.nix
index ec3663eed1c9..014cb864676d 100644
--- a/pkgs/by-name/li/libindicator/package.nix
+++ b/pkgs/by-name/li/libindicator/package.nix
@@ -9,7 +9,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "libindicator-gtk3";
+  pname = "libindicator";
   version = "12.10.1";
 
   src = fetchurl {
diff --git a/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix b/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix
index 64187a25f7ad..4c7edcc5e0ca 100644
--- a/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix
+++ b/pkgs/by-name/wi/wingpanel-indicator-namarupa/package.nix
@@ -10,7 +10,7 @@
   vala,
   gtk3,
   libgee,
-  libindicator-gtk3,
+  libindicator,
   pantheon,
   indicator-application-gtk3,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
   buildInputs = [
     gtk3
     libgee
-    libindicator-gtk3
+    libindicator
     pantheon.granite
     pantheon.wingpanel
   ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3eb650b26241..8723f305c69d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1297,6 +1297,7 @@ mapAliases {
   libICE = libice; # Added 2026-02-04
   libiconv-darwin = throw "'libiconv-darwin' has been renamed to/replaced by 'darwin.libiconv'"; # Converted to throw 2025-10-27
   libindicator-gtk2 = throw "'libindicator-gtk2' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-10
+  libindicator-gtk3 = libindicator; # Added 2026-08-10
   libixp_hg = throw "'libixp_hg' has been renamed to/replaced by 'libixp'"; # Converted to throw 2025-10-27
   libkkc = throw "'libkkc' has been removed due to lack of maintenance. Consider using anthy instead"; # Added 2025-08-28
   libkkc-data = throw "'libkkc-data' has been removed as it depended on libkkc which was removed"; # Added 2025-08-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6da542c7e4c3..5e2f9ee4bda7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5971,7 +5971,6 @@ with pkgs;
     genPosixLockObjOnly = true;
   };
 
-  libindicator-gtk3 = libindicator;
   inherit (callPackage ../development/libraries/libliftoff { }) libliftoff_0_4 libliftoff_0_5;
   libliftoff = libliftoff_0_5;
 
