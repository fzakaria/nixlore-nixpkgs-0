From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] profanity: 0.17.0 -> 0.18.2
Date: Thu, 11 Jun 2026 02:01:23 +0000
Message-ID: <530564.patch.66092a5e1e2f@nixpkgs.nixlore.dev>
In-Reply-To: <530564@nixpkgs.nixlore.dev>
References: <530564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530564/commits/66092a5e1e2f7894a85ca97b8b3eeaf497ffb202
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/profanity/default.nix  | 65 +++++++++++--------
 .../profanity/patches/packages-osx.patch      | 13 ----
 2 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 31c6c9cdfc6e..008b7b574509 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
+  meson,
+  ninja,
   cmocka,
   curl,
   expat,
@@ -12,7 +12,6 @@
   glibcLocales,
   libstrophe,
   libmicrohttpd,
-  libotr,
   libuuid,
   ncurses,
   openssl,
@@ -35,41 +34,39 @@
   python3,
   traySupport ? true,
   gtk3,
+  otrSupport ? true,
+  libotr,
+  avatarScalingSupport ? true,
+  spellcheckSupport ? true,
+  enchant,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "profanity";
-  version = "0.17.0";
+  version = "0.18.2";
 
   src = fetchFromGitHub {
     owner = "profanity-im";
     repo = "profanity";
     rev = finalAttrs.version;
-    hash = "sha256-fZFLEkbwiYeAtnqDOImV8aXbYGMqO9TEcXPFMuchJaE=";
+    hash = "sha256-rPiYzG5KvJyKt7b99AImmO6wTYxZPFcf/6Xhz8SrgIo=";
   };
 
-  patches = [
-    ./patches/packages-osx.patch
-  ];
-
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    glibcLocales
+    meson
     pkg-config
+    ninja
   ];
 
   buildInputs = [
-    cmocka
     curl
     expat
     expect
     glib
     libstrophe
     libmicrohttpd
-    libotr
     libuuid
     ncurses
     openssl
@@ -91,22 +88,38 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals pgpSupport [ gpgme ]
   ++ lib.optionals pythonPluginSupport [ python3 ]
-  ++ lib.optionals traySupport [ gtk3 ];
+  ++ lib.optionals traySupport [ gtk3 ]
+  ++ lib.optionals otrSupport [ libotr ]
+  ++ lib.optionals spellcheckSupport [ enchant ]
+  ++ lib.optionals avatarScalingSupport [ gdk-pixbuf ];
 
-  # Enable feature flags, so that build fail if libs are missing
-  configureFlags = [
-    "--enable-c-plugins"
-    "--enable-otr"
-  ]
-  ++ lib.optionals notifySupport [ "--enable-notifications" ]
-  ++ lib.optionals traySupport [ "--enable-icons-and-clipboard" ]
-  ++ lib.optionals pgpSupport [ "--enable-pgp" ]
-  ++ lib.optionals pythonPluginSupport [ "--enable-python-plugins" ]
-  ++ lib.optionals omemoSupport [ "--enable-omemo" ];
+  # see also: https://profanity-im.github.io/guide/latest/build.html#expl
+  mesonFlags = [
+    (lib.mesonBool "tests" finalAttrs.doCheck)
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
 
   doCheck = true;
+  nativeCheckInputs = [
+    cmocka
 
-  env.LC_ALL = "en_US.utf8";
+    # when stabber is found, functional tests are enabled which take a very long time
+    # stabber
+  ];
 
   meta = {
     homepage = "https://profanity-im.github.io";
diff --git a/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch b/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch
deleted file mode 100644
index 796ec6b0a615..000000000000
--- a/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 5c00aca..eb78060 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -23,7 +23,6 @@ PLATFORM="unknown"
- AS_CASE([$host_os],
-     [freebsd*], [PLATFORM="freebsd"],
-     [openbsd*], [PLATFORM="openbsd"],
--    [darwin*], [PLATFORM="osx"],
-     [cygwin], [PLATFORM="cygwin"],
-     [PLATFORM="nix"])
- 
-
