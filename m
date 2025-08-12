From: "Bang Lee" <qusicx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] slock: migrate to pkgs/by-name
Date: Tue, 12 Aug 2025 02:49:11 +0000
Message-ID: <432977.patch.8a20059113be@nixpkgs.nixlore.dev>
In-Reply-To: <432977@nixpkgs.nixlore.dev>
References: <432977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432977/commits/8a20059113be6bb020cbdf36d998cc1d22b5e8cc
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slock/package.nix        | 66 ++++++++++++++++++++++++
 pkgs/misc/screensavers/slock/default.nix | 66 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/sl/slock/package.nix
 delete mode 100644 pkgs/misc/screensavers/slock/default.nix

diff --git a/pkgs/by-name/sl/slock/package.nix b/pkgs/by-name/sl/slock/package.nix
new file mode 100644
index 000000000000..a8fbfe8f7b90
--- /dev/null
+++ b/pkgs/by-name/sl/slock/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  writeText,
+  xorgproto,
+  libX11,
+  libXext,
+  libXrandr,
+  libxcrypt,
+  config,
+  conf ? config.slock.conf or null,
+  patches ? config.slock.patches or [ ],
+  extraLibs ? config.slock.extraLibs or [ ],
+  # update script dependencies
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "slock";
+  version = "1.5";
+
+  src = fetchurl {
+    url = "https://dl.suckless.org/tools/slock-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ruHj+/aid/tiWjg4BzuXm2SD57rKTOgvVt4f8ZLbDk0=";
+  };
+
+  buildInputs = [
+    xorgproto
+    libX11
+    libXext
+    libXrandr
+    libxcrypt
+  ]
+  ++ extraLibs;
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postPatch = "sed -i '/chmod u+s/d' Makefile";
+
+  preBuild = lib.optionalString (conf != null) ''
+    cp ${writeText "config.def.h" conf} config.def.h
+  '';
+
+  inherit patches;
+
+  makeFlags = [ "CC:=$(CC)" ];
+
+  passthru.updateScript = gitUpdater {
+    url = "git://git.suckless.org/slock";
+  };
+
+  meta = with lib; {
+    homepage = "https://tools.suckless.org/slock";
+    description = "Simple X display locker";
+    mainProgram = "slock";
+    longDescription = ''
+      Simple X display locker. This is the simplest X screen locker.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      qusic
+    ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
deleted file mode 100644
index a8fbfe8f7b90..000000000000
--- a/pkgs/misc/screensavers/slock/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  writeText,
-  xorgproto,
-  libX11,
-  libXext,
-  libXrandr,
-  libxcrypt,
-  config,
-  conf ? config.slock.conf or null,
-  patches ? config.slock.patches or [ ],
-  extraLibs ? config.slock.extraLibs or [ ],
-  # update script dependencies
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "slock";
-  version = "1.5";
-
-  src = fetchurl {
-    url = "https://dl.suckless.org/tools/slock-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ruHj+/aid/tiWjg4BzuXm2SD57rKTOgvVt4f8ZLbDk0=";
-  };
-
-  buildInputs = [
-    xorgproto
-    libX11
-    libXext
-    libXrandr
-    libxcrypt
-  ]
-  ++ extraLibs;
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  postPatch = "sed -i '/chmod u+s/d' Makefile";
-
-  preBuild = lib.optionalString (conf != null) ''
-    cp ${writeText "config.def.h" conf} config.def.h
-  '';
-
-  inherit patches;
-
-  makeFlags = [ "CC:=$(CC)" ];
-
-  passthru.updateScript = gitUpdater {
-    url = "git://git.suckless.org/slock";
-  };
-
-  meta = with lib; {
-    homepage = "https://tools.suckless.org/slock";
-    description = "Simple X display locker";
-    mainProgram = "slock";
-    longDescription = ''
-      Simple X display locker. This is the simplest X screen locker.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      qusic
-    ];
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2020f92f5c96..ae506332a7d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15898,8 +15898,6 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  slock = callPackage ../misc/screensavers/slock { };
-
   snscrape = with python3Packages; toPythonApplication snscrape;
 
   sourceAndTags = callPackage ../misc/source-and-tags {
