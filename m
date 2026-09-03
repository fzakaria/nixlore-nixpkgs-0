From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvolicon: drop
Date: Thu, 03 Sep 2026 09:01:43 +0000
Message-ID: <559450.patch.2e4b7f306834@nixpkgs.nixlore.dev>
In-Reply-To: <559450@nixpkgs.nixlore.dev>
References: <559450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559450/commits/2e4b7f306834ce746a23939edfd013976c6877af
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/Hjdskes/gvolicon
---
 pkgs/by-name/gv/gvolicon/package.nix | 51 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/gv/gvolicon/package.nix

diff --git a/pkgs/by-name/gv/gvolicon/package.nix b/pkgs/by-name/gv/gvolicon/package.nix
deleted file mode 100644
index e901fe06216a..000000000000
--- a/pkgs/by-name/gv/gvolicon/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeWrapper,
-  alsa-lib,
-  pkg-config,
-  fetchFromGitHub,
-  gtk3,
-  adwaita-icon-theme,
-  gdk-pixbuf,
-  librsvg,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation {
-  pname = "gvolicon";
-  version = "0-unstable-2014-04-28";
-
-  src = fetchFromGitHub {
-    owner = "Hjdskes";
-    repo = "gvolicon";
-    rev = "0d65a396ba11f519d5785c37fec3e9a816217a07";
-    sha256 = "sha256-lm5OfryV1/1T1RgsVDdp0Jg5rh8AND8M3ighfrznKes=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-  buildInputs = [
-    alsa-lib
-    gtk3
-    gdk-pixbuf
-    adwaita-icon-theme
-    librsvg
-    wrapGAppsHook3
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE";
-
-  meta = {
-    description = "Simple and lightweight volume icon that sits in your system tray";
-    homepage = "https://github.com/Hjdskes/gvolicon";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.bennofs ];
-    mainProgram = "gvolicon";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..9f6ded6b79d7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1103,6 +1103,7 @@ mapAliases {
   guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
   gupnp = throw "'gupnp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using 'gupnp_1_6' instead"; # Added 2026-06-07
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
+  gvolicon = throw "'gvolicon' has been removed because upstream archived the project in January 2018."; # Added 2026-09-02
   gwrap = warnAlias "The 'gwrap' alias has been removed. The correct name of the package is 'g-wrap'" g-wrap; # Added 2026-01-25
   gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
   gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
