From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexchat: drop
Date: Tue, 28 Jul 2026 00:23:52 +0000
Message-ID: <546496.patch.61e9819004b5@nixpkgs.nixlore.dev>
In-Reply-To: <546496@nixpkgs.nixlore.dev>
References: <546496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546496/commits/61e9819004b5ddae83b7bef534be62413db32b3b
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexchat/package.nix | 90 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/he/hexchat/package.nix

diff --git a/pkgs/by-name/he/hexchat/package.nix b/pkgs/by-name/he/hexchat/package.nix
deleted file mode 100644
index 3cf5cf778b59..000000000000
--- a/pkgs/by-name/he/hexchat/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  dbus-glib,
-  desktop-file-utils,
-  enchant_2,
-  fetchFromGitHub,
-  gtk2,
-  isocodes,
-  lib,
-  libcanberra-gtk2,
-  libnotify,
-  libproxy,
-  lua,
-  makeWrapper,
-  meson,
-  ninja,
-  openssl,
-  pciutils,
-  perl,
-  pkg-config,
-  python3Packages,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hexchat";
-  version = "2.16.2";
-
-  src = fetchFromGitHub {
-    owner = "hexchat";
-    repo = "hexchat";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-rgaXqXbBWlfSyz+CT0jRLyfGOR1cYYnRhEAu7AsaWus=";
-  };
-
-  #hexchat and hexchat-text loads enchant spell checking library at run time and so it needs to have route to the path
-  postPatch = ''
-    sed -i "s,libenchant-2.so.2,${enchant_2}/lib/libenchant-2.so.2,g" src/fe-gtk/sexy-spell-entry.c
-    sed -i "/flag.startswith('-I')/i if flag.contains('no-such-path')\ncontinue\nendif" plugins/perl/meson.build
-    chmod +x meson_post_install.py
-    for f in meson_post_install.py \
-             plugins/perl/generate_header.py \
-             plugins/python/generate_plugin.py \
-             po/validate-textevent-translations \
-             src/common/make-te.py
-    do
-      patchShebangs $f
-    done
-  '';
-
-  mesonFlags = [
-    "-Dwith-lua=lua"
-    "-Dtext-frontend=true"
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    dbus-glib
-    desktop-file-utils
-    gtk2
-    isocodes
-    libcanberra-gtk2
-    libnotify
-    libproxy
-    lua
-    openssl
-    pciutils
-    perl
-    python3Packages.cffi
-    python3Packages.python
-    python3Packages.setuptools
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/hexchat --prefix PYTHONPATH : "$PYTHONPATH"
-  '';
-
-  meta = {
-    description = "Popular and easy to use graphical IRC (chat) client";
-    homepage = "https://hexchat.github.io/";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 36e5893c29bb..0907c097a256 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1043,6 +1043,7 @@ mapAliases {
   haxor-news = throw "'haxor-news' has been removed as it is unmaintained"; # Added 2026-06-16
   helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
   heptabase = throw "'heptabase' bas been removed due to lack of maintenance."; # Added 2026-05-31
+  hexchat = throw "'hexchat' has been removed due to being archived upstream and relying on gtk2."; # Added 2026-07-28
   hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
