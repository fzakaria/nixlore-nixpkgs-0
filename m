From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] recapp: drop
Date: Mon, 25 May 2026 08:25:04 +0000
Message-ID: <523922.patch.9d5fd1cfd2c6@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/9d5fd1cfd2c6502dd202d3c0000b5ef3277cb97c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/amikha1lov/RecApp
---
 pkgs/by-name/re/recapp/package.nix | 88 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/re/recapp/package.nix

diff --git a/pkgs/by-name/re/recapp/package.nix b/pkgs/by-name/re/recapp/package.nix
deleted file mode 100644
index 9a11a72a15c3..000000000000
--- a/pkgs/by-name/re/recapp/package.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  appstream-glib,
-  desktop-file-utils,
-  gettext,
-  glib,
-  gobject-introspection,
-  gtk3,
-  gst_all_1,
-  libnotify,
-  librsvg,
-  meson,
-  ninja,
-  pkg-config,
-  slop,
-  wrapGAppsHook3,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "recapp";
-  version = "1.1.1";
-
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "amikha1lov";
-    repo = "RecApp";
-    rev = "v${finalAttrs.version}";
-    sha256 = "08bpfcqgw0lj6j7y5b2i18kffawlzp6pfk4wdpmk29vwmgk9s9yc";
-  };
-
-  postPatch = ''
-    patchShebangs build-aux/meson
-  '';
-
-  nativeBuildInputs = [
-    appstream-glib
-    desktop-file-utils
-    gettext
-    glib
-    gtk3
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    libnotify
-    librsvg
-    gtk3
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pulsectl
-    pydbus
-    pygobject3
-  ];
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-      "--prefix" "PATH" ":" "${
-        lib.makeBinPath [
-          gst_all_1.gstreamer.dev
-          slop
-        ]
-      }"
-    )
-  '';
-
-  meta = {
-    description = "User friendly Open Source screencaster for Linux written in GTK";
-    homepage = "https://github.com/amikha1lov/RecApp";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    mainProgram = "recapp";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d59c2e46f00..3922d49e4229 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2365,6 +2365,7 @@ mapAliases {
   raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
   react-native-debugger = throw "'react-native-debugger' has been removed as it was unmaintained upstream and vendoring an EOL version of Electron"; # Added 2026-09-02
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
+  recapp = throw "'recapp' is unmaintained and has been removed"; # Added 2026-05-25
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
   redoc-cli = throw "'redoc-cli' been removed because it has been marked as broken since at least November 2024. Consider using 'redocly' instead."; # Added 2025-10-01
