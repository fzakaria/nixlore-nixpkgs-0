From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pidginPackages.pidgin-indicator: drop
Date: Mon, 10 Aug 2026 20:34:29 +0000
Message-ID: <551259.patch.5449126213b1@nixpkgs.nixlore.dev>
In-Reply-To: <551259@nixpkgs.nixlore.dev>
References: <551259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551259/commits/5449126213b1132c013208452f96a5087ea698dc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package appears to have a hard dependency on libappindicator-gtk2,
which is being removed from Nixpkgs for its gtk 2 dependency. replacing
it with libappindicator-gtk3 and libayatana-appindicator both fail to
configure.

pidgin 2 is on the chopping block for its hard requirement on gtk 2
anyway, so this is likely not too big a deal.
---
 .../pidgin/pidgin-plugins/default.nix         |  3 +-
 .../pidgin-indicator/default.nix              | 42 -------------------
 2 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-indicator/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
index e8ec34c01f10..47cac9288547 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
@@ -20,8 +20,6 @@ lib.makeScope newScope (
 
     pidginPackages = self;
 
-    pidgin-indicator = callPackage ./pidgin-indicator { };
-
     pidgin-latex = callPackage ./pidgin-latex {
       texLive = texliveBasic;
     };
@@ -55,6 +53,7 @@ lib.makeScope newScope (
   }
   // lib.optionalAttrs config.allowAliases {
     tdlib-purple = throw "'pidginPackages.tdlib-purple' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+    pidgin-indicator = throw "'pidginPackages.pidgin-indicator' has been removed as it depended on libappindicator-gtk2, which was removed for depending on the deprecated GTK 2 engine."; # Added 2026-08-10
     purple-matrix = throw "'pidginPackages.purple-matrix' has been unmaintained since April 2022, so it was removed.";
     pidgin-skypeweb = throw "'pidginPackages.pidgin-skypeweb' has been removed since Skype was shut down in May 2025.";
     purple-hangouts = throw "'pidginPackages.purple-hangouts' has been removed as Hangouts Classic is obsolete and migrated to Google Chat.";
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-indicator/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-indicator/default.nix
deleted file mode 100644
index d2de73f864b8..000000000000
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-indicator/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  autoreconfHook,
-  fetchFromGitHub,
-  glib,
-  intltool,
-  lib,
-  libappindicator-gtk2,
-  libtool,
-  pidgin,
-  stdenv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pidgin-indicator";
-  version = "1.0.1";
-
-  src = fetchFromGitHub {
-    owner = "philipl";
-    repo = "pidgin-indicator";
-    rev = version;
-    sha256 = "sha256-CdA/aUu+CmCRbVBKpJGydicqFQa/rEsLWS3MBKlH2/M=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    intltool
-  ];
-  buildInputs = [
-    glib
-    libappindicator-gtk2
-    libtool
-    pidgin
-  ];
-
-  meta = {
-    description = "AppIndicator and KStatusNotifierItem Plugin for Pidgin";
-    homepage = "https://github.com/philipl/pidgin-indicator";
-    maintainers = with lib.maintainers; [ imalison ];
-    license = lib.licenses.gpl2;
-    platforms = with lib.platforms; linux;
-  };
-}
