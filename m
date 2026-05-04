From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] polychromatic: 0.9.3 -> 0.9.7
Date: Mon, 04 May 2026 21:30:17 +0000
Message-ID: <516643.patch.0416c05f98de@nixpkgs.nixlore.dev>
In-Reply-To: <516643@nixpkgs.nixlore.dev>
References: <516643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516643/commits/0416c05f98deb8484358a9c3ac8b9e92c96a1491
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

  - https://github.com/polychromatic/polychromatic/releases/tag/v0.9.4
  - https://github.com/polychromatic/polychromatic/releases/tag/v0.9.5
  - https://github.com/polychromatic/polychromatic/releases/tag/v0.9.6
  - https://github.com/polychromatic/polychromatic/releases/tag/v0.9.7

Done:

- build-styles.sh and thus sassc is no longer used, so removed both.
- Added changelogs link.
---
 pkgs/by-name/po/polychromatic/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/po/polychromatic/package.nix b/pkgs/by-name/po/polychromatic/package.nix
index ddf6499988ad..4ab49d3f54c7 100644
--- a/pkgs/by-name/po/polychromatic/package.nix
+++ b/pkgs/by-name/po/polychromatic/package.nix
@@ -4,7 +4,6 @@
   gettext,
   ninja,
   meson,
-  sassc,
   python3Packages,
   gobject-introspection,
   wrapGAppsHook3,
@@ -18,35 +17,27 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "polychromatic";
-  version = "0.9.3";
+  version = "0.9.7";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "polychromatic";
     repo = "polychromatic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fw4XLaivf8kRkNaemHvd9zcVKn87ZZhP+ZDJsCJHv/4=";
+    hash = "sha256-2Uo6/74o+cSQQsYsE+7nVDsetnaYjQzL8xkJhUN3E2o=";
   };
 
   postPatch = ''
     patchShebangs scripts
-    substituteInPlace scripts/build-styles.sh \
-      --replace-fail '$(which sassc 2>/dev/null)' '${sassc}/bin/sassc' \
-      --replace-fail '$(which sass 2>/dev/null)' '${sassc}/bin/sass'
     substituteInPlace polychromatic/paths.py \
       --replace-fail "/usr/share/polychromatic" "$out/share/polychromatic"
   '';
 
-  preConfigure = ''
-    scripts/build-styles.sh
-  '';
-
   nativeBuildInputs = [
     gettext
     gobject-introspection
     meson
     ninja
-    sassc
     wrapGAppsHook3
     qt6.wrapQtAppsHook
     qt6.qtbase
@@ -89,6 +80,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       Polychromatic is a frontend for OpenRazer that enables Razer devices
       to control lighting effects and more on GNU/Linux.
     '';
+    changelog = "https://github.com/polychromatic/polychromatic/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ evanjs ];
