From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] profanity: migrate to by-name
Date: Mon, 01 Jun 2026 17:10:11 +0000
Message-ID: <526793.patch.424d5fecf672@nixpkgs.nixlore.dev>
In-Reply-To: <526793@nixpkgs.nixlore.dev>
References: <526793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526793/commits/424d5fecf67215979acfefc6a2dcc901cd305da6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/profanity/default.nix  | 144 ------------------
 pkgs/by-name/pr/profanity/package.nix         | 144 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 144 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/profanity/default.nix
 create mode 100644 pkgs/by-name/pr/profanity/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
deleted file mode 100644
index 7f4780fb80ff..000000000000
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  config,
-  meson,
-  ninja,
-  cmocka,
-  curl,
-  expat,
-  expect,
-  glib,
-  glibcLocales,
-  libstrophe,
-  libmicrohttpd,
-  libuuid,
-  ncurses,
-  openssl,
-  pkg-config,
-  readline,
-  sqlite,
-
-  # Read from config.profanity, falling back to true
-  autoAwaySupport ? config.profanity.autoAwaySupport or true,
-  libxscrnsaver,
-  libx11,
-
-  notifySupport ? config.profanity.notifySupport or true,
-  libnotify,
-  gdk-pixbuf,
-
-  omemoSupport ? config.profanity.omemoSupport or true,
-  libsignal-protocol-c,
-  libgcrypt,
-  qrencode,
-
-  pgpSupport ? config.profanity.pgpSupport or true,
-  gpgme,
-
-  pythonPluginSupport ? config.profanity.pythonPluginSupport or true,
-  python3,
-
-  traySupport ? config.profanity.traySupport or true,
-  gtk3,
-  otrSupport ? true,
-  libotr,
-  avatarScalingSupport ? true,
-  spellcheckSupport ? true,
-  enchant,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "profanity";
-  version = "0.18.2";
-
-  src = fetchFromGitHub {
-    owner = "profanity-im";
-    repo = "profanity";
-    tag = finalAttrs.version;
-    hash = "sha256-rPiYzG5KvJyKt7b99AImmO6wTYxZPFcf/6Xhz8SrgIo=";
-  };
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-  ];
-
-  buildInputs = [
-    curl
-    expat
-    expect
-    glib
-    libstrophe
-    libmicrohttpd
-    libuuid
-    ncurses
-    openssl
-    readline
-    sqlite
-  ]
-  ++ lib.optionals autoAwaySupport [
-    libxscrnsaver
-    libx11
-  ]
-  ++ lib.optionals notifySupport [
-    libnotify
-    gdk-pixbuf
-  ]
-  ++ lib.optionals omemoSupport [
-    libsignal-protocol-c
-    libgcrypt
-    qrencode
-  ]
-  ++ lib.optionals pgpSupport [ gpgme ]
-  ++ lib.optionals pythonPluginSupport [ python3 ]
-  ++ lib.optionals traySupport [ gtk3 ]
-  ++ lib.optionals otrSupport [ libotr ]
-  ++ lib.optionals spellcheckSupport [ enchant ]
-  ++ lib.optionals avatarScalingSupport [ gdk-pixbuf ];
-
-  # see also: https://profanity-im.github.io/guide/latest/build.html#expl
-  mesonFlags = [
-    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
-    (lib.mesonEnable "notifications" notifySupport)
-    (lib.mesonEnable "python-plugins" pythonPluginSupport)
-    (lib.mesonEnable "c-plugins" true)
-    (lib.mesonEnable "otr" otrSupport)
-    (lib.mesonEnable "pgp" pgpSupport)
-    (lib.mesonEnable "omemo" omemoSupport)
-    (lib.mesonEnable "omemo-qrcode" omemoSupport)
-    (lib.mesonEnable "icons-and-clipboard" traySupport)
-    (lib.mesonEnable "gdk-pixbuf" avatarScalingSupport)
-    (lib.mesonEnable "xscreensaver" autoAwaySupport)
-    (lib.mesonEnable "spellcheck" spellcheckSupport)
-  ];
-
-  # this build directory is hard coded by the tests:
-  # https://github.com/profanity-im/profanity/blob/c9033aae568d1a8f5435c566f31aa165718c7726/tests/functionaltests/proftest.c#L275
-  mesonBuildDir = "build_run";
-
-  doCheck = true;
-  nativeCheckInputs = [
-    cmocka
-
-    # when stabber is found, functional tests are enabled which take a very long time
-    # stabber
-  ];
-
-  meta = {
-    homepage = "https://profanity-im.github.io";
-    description = "Console based XMPP client";
-    mainProgram = "profanity";
-    longDescription = ''
-      Profanity is a console based XMPP client written in C using ncurses and
-      libstrophe, inspired by Irssi.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.devhell ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/pr/profanity/package.nix b/pkgs/by-name/pr/profanity/package.nix
new file mode 100644
index 000000000000..7f4780fb80ff
--- /dev/null
+++ b/pkgs/by-name/pr/profanity/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  config,
+  meson,
+  ninja,
+  cmocka,
+  curl,
+  expat,
+  expect,
+  glib,
+  glibcLocales,
+  libstrophe,
+  libmicrohttpd,
+  libuuid,
+  ncurses,
+  openssl,
+  pkg-config,
+  readline,
+  sqlite,
+
+  # Read from config.profanity, falling back to true
+  autoAwaySupport ? config.profanity.autoAwaySupport or true,
+  libxscrnsaver,
+  libx11,
+
+  notifySupport ? config.profanity.notifySupport or true,
+  libnotify,
+  gdk-pixbuf,
+
+  omemoSupport ? config.profanity.omemoSupport or true,
+  libsignal-protocol-c,
+  libgcrypt,
+  qrencode,
+
+  pgpSupport ? config.profanity.pgpSupport or true,
+  gpgme,
+
+  pythonPluginSupport ? config.profanity.pythonPluginSupport or true,
+  python3,
+
+  traySupport ? config.profanity.traySupport or true,
+  gtk3,
+  otrSupport ? true,
+  libotr,
+  avatarScalingSupport ? true,
+  spellcheckSupport ? true,
+  enchant,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "profanity";
+  version = "0.18.2";
+
+  src = fetchFromGitHub {
+    owner = "profanity-im";
+    repo = "profanity";
+    tag = finalAttrs.version;
+    hash = "sha256-rPiYzG5KvJyKt7b99AImmO6wTYxZPFcf/6Xhz8SrgIo=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [
+    curl
+    expat
+    expect
+    glib
+    libstrophe
+    libmicrohttpd
+    libuuid
+    ncurses
+    openssl
+    readline
+    sqlite
+  ]
+  ++ lib.optionals autoAwaySupport [
+    libxscrnsaver
+    libx11
+  ]
+  ++ lib.optionals notifySupport [
+    libnotify
+    gdk-pixbuf
+  ]
+  ++ lib.optionals omemoSupport [
+    libsignal-protocol-c
+    libgcrypt
+    qrencode
+  ]
+  ++ lib.optionals pgpSupport [ gpgme ]
+  ++ lib.optionals pythonPluginSupport [ python3 ]
+  ++ lib.optionals traySupport [ gtk3 ]
+  ++ lib.optionals otrSupport [ libotr ]
+  ++ lib.optionals spellcheckSupport [ enchant ]
+  ++ lib.optionals avatarScalingSupport [ gdk-pixbuf ];
+
+  # see also: https://profanity-im.github.io/guide/latest/build.html#expl
+  mesonFlags = [
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonEnable "notifications" notifySupport)
+    (lib.mesonEnable "python-plugins" pythonPluginSupport)
+    (lib.mesonEnable "c-plugins" true)
+    (lib.mesonEnable "otr" otrSupport)
+    (lib.mesonEnable "pgp" pgpSupport)
+    (lib.mesonEnable "omemo" omemoSupport)
+    (lib.mesonEnable "omemo-qrcode" omemoSupport)
+    (lib.mesonEnable "icons-and-clipboard" traySupport)
+    (lib.mesonEnable "gdk-pixbuf" avatarScalingSupport)
+    (lib.mesonEnable "xscreensaver" autoAwaySupport)
+    (lib.mesonEnable "spellcheck" spellcheckSupport)
+  ];
+
+  # this build directory is hard coded by the tests:
+  # https://github.com/profanity-im/profanity/blob/c9033aae568d1a8f5435c566f31aa165718c7726/tests/functionaltests/proftest.c#L275
+  mesonBuildDir = "build_run";
+
+  doCheck = true;
+  nativeCheckInputs = [
+    cmocka
+
+    # when stabber is found, functional tests are enabled which take a very long time
+    # stabber
+  ];
+
+  meta = {
+    homepage = "https://profanity-im.github.io";
+    description = "Console based XMPP client";
+    mainProgram = "profanity";
+    longDescription = ''
+      Profanity is a console based XMPP client written in C using ncurses and
+      libstrophe, inspired by Irssi.
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.devhell ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9022c26614fc..2eb2389f9574 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9205,10 +9205,6 @@ with pkgs;
 
   inherit (pidginPackages) pidgin;
 
-  # perhaps there are better apps for this task? It's how I had configured my previous system.
-  # And I don't want to rewrite all rules
-  profanity = callPackage ../applications/networking/instant-messengers/profanity { };
-
   puredata-with-plugins =
     plugins: callPackage ../by-name/pu/puredata/wrapper.nix { inherit plugins; };
 
