From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emote: 4.1.0 -> 5.2.0
Date: Tue, 17 Nov 2026 01:01:40 +0000
Message-ID: <589269.patch.8ed7e6e124f6@nixpkgs.nixlore.dev>
In-Reply-To: <589269@nixpkgs.nixlore.dev>
References: <589269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589269/commits/8ed7e6e124f66d97527d8fbd48c6c00e22fb8a4e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tom-james-watson/Emote/compare/v4.1.0...v5.2.0

Changelog: https://github.com/tom-james-watson/Emote/releases/tag/v5.2.0
---
 pkgs/by-name/em/emote/package.nix | 37 ++++++++++---------------------
 1 file changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/em/emote/package.nix b/pkgs/by-name/em/emote/package.nix
index 72c1e324b594..4591b6076db8 100644
--- a/pkgs/by-name/em/emote/package.nix
+++ b/pkgs/by-name/em/emote/package.nix
@@ -1,62 +1,49 @@
 {
   lib,
   fetchFromGitHub,
-  python3Packages,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
   meson,
   ninja,
   pkg-config,
-  wrapGAppsHook3,
-  gobject-introspection,
-  keybinder3,
-  xdotool,
+  python3Packages,
   wl-clipboard,
+  wrapGAppsHook4,
+  xdotool,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "emote";
-  version = "4.1.0";
+  version = "5.2.0";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "tom-james-watson";
     repo = "Emote";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-c5EY1Cc3oD8EG1oTChbl10jJlNeAETQbAFGoA9Lw5PY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-C5Ycew0Y+G08ItujlqgHIEiC85me9+md9OUzFtJhS3w=";
   };
 
-  postPatch = ''
-    substituteInPlace emote/picker.py \
-      --replace-fail 'os.environ.get("SNAP_VERSION", "dev build")' "'$version'"
-    substituteInPlace emote/config.py \
-      --replace-fail 'is_flatpak = os.environ.get("FLATPAK") is not None' 'is_flatpak = False' \
-      --replace-fail 'os.environ.get("SNAP")' "'$out/share/emote'"
-  '';
-
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    wrapGAppsHook3
+    wrapGAppsHook4
     gobject-introspection
   ];
 
   buildInputs = [
     # used by gobject-introspection's setup-hook and only detected at runtime
-    keybinder3
+    libadwaita
+    gtk4
   ];
 
   dependencies = with python3Packages; [
-    dbus-python.out # don't propagate dev output
-    manimpango
     pygobject3.out # don't propagate dev output
     setproctitle
   ];
 
-  postInstall = ''
-    rm $out/share/emote/emote/{emote.in,meson.build}
-    rm $out/share/emote/static/{meson.build,com.tomjwatson.Emote.desktop,prepare-launch}
-  '';
-
   dontWrapGApps = true;
   preFixup = ''
     makeWrapperArgs+=(
