From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] ticcutils: move to by-name
Date: Tue, 07 Oct 2025 19:29:30 +0000
Message-ID: <449618.patch.7180468bc2cf@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/7180468bc2cf3e379d6d2f373e3564a036501d8a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticcutils/package.nix         | 55 +++++++++++++++++++
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../LanguageMachines-ticcutils.json           |  5 --
 .../libraries/languagemachines/ticcutils.nix  | 52 ------------------
 4 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/ti/ticcutils/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ticcutils.json
 delete mode 100644 pkgs/development/libraries/languagemachines/ticcutils.nix

diff --git a/pkgs/by-name/ti/ticcutils/package.nix b/pkgs/by-name/ti/ticcutils/package.nix
new file mode 100644
index 000000000000..1ac4e9457bd2
--- /dev/null
+++ b/pkgs/by-name/ti/ticcutils/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  libtool,
+  autoreconfHook,
+  pkg-config,
+  autoconf-archive,
+  libxml2,
+  zlib,
+  bzip2,
+  libtar,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ticcutils";
+  version = "0.15";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "ticcutils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1+Plo2yZyDJWn/Yk4pawQGzwdx2UBfER9ZYAYLgYGh0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libtool
+    autoconf-archive
+    libxml2
+    # optional:
+    zlib
+    bzip2
+    libtar
+    # broken but optional: boost
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "This module contains useful functions for general use in the TiCC software stack and beyond";
+    homepage = "https://github.com/LanguageMachines/ticcutils";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index 8a490bbc9867..1515a68a296d 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -4,7 +4,7 @@ let
   icu = pkgs.icu60;
 in
 {
-  ticcutils = callPackage ./ticcutils.nix { };
+  ticcutils = pkgs.ticcutils;
   libfolia = callPackage ./libfolia.nix { inherit icu; };
   ucto = callPackage ./ucto.nix { inherit icu; };
   uctodata = callPackage ./uctodata.nix { };
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ticcutils.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ticcutils.json
deleted file mode 100644
index 11069c6b02c7..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-ticcutils.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "v0.15",
-  "url": "https://api.github.com/repos/LanguageMachines/ticcutils/tarball/v0.15",
-  "sha256": "0lssb1klx2flmr6fy78j37i5lbq3gfhzjx24j6n72ndm2rvprvcn"
-}
diff --git a/pkgs/development/libraries/languagemachines/ticcutils.nix b/pkgs/development/libraries/languagemachines/ticcutils.nix
deleted file mode 100644
index 2c828e557d9d..000000000000
--- a/pkgs/development/libraries/languagemachines/ticcutils.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-  libtool,
-  pkg-config,
-  autoconf-archive,
-  libxml2,
-  zlib,
-  bzip2,
-  libtar,
-}:
-
-let
-  release = lib.importJSON ./release-info/LanguageMachines-ticcutils.json;
-in
-
-stdenv.mkDerivation {
-  pname = "ticcutils";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "ticcutils-${release.version}.tar.gz";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    automake
-    autoconf
-  ];
-  buildInputs = [
-    libtool
-    autoconf-archive
-    libxml2
-    # optional:
-    zlib
-    bzip2
-    libtar
-    # broken but optional: boost
-  ];
-  preConfigure = "sh bootstrap.sh";
-
-  meta = with lib; {
-    description = "This module contains useful functions for general use in the TiCC software stack and beyond";
-    homepage = "https://github.com/LanguageMachines/ticcutils";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-  };
-
-}
