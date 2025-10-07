From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] frogdata: move to by-name
Date: Tue, 07 Oct 2025 19:29:37 +0000
Message-ID: <449618.patch.daa9c7c2a935@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/daa9c7c2a93586aeb6f8c0fe3104c81f63d243ab
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frogdata/package.nix          | 44 ++++++++++++++++++
 .../libraries/languagemachines/frogdata.nix   | 45 -------------------
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../LanguageMachines-frogdata.json            |  5 ---
 4 files changed, 45 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/fr/frogdata/package.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/frogdata.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/release-info/LanguageMachines-frogdata.json

diff --git a/pkgs/by-name/fr/frogdata/package.nix b/pkgs/by-name/fr/frogdata/package.nix
new file mode 100644
index 000000000000..38700c13dcc1
--- /dev/null
+++ b/pkgs/by-name/fr/frogdata/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  autoreconfHook,
+  libtool,
+  pkg-config,
+  autoconf-archive,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "frogdata";
+  version = "0.13";
+
+  src = fetchFromGitHub {
+    owner = "LanguageMachines";
+    repo = "frogdata";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f3rPjc8iYPVJsL6pez2WBw+rCxy6xm3DzOi8S+PDkvg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+  buildInputs = [
+    libtool
+    autoconf-archive
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = with lib; {
+    description = "Data for Frog, a Tagger-Lemmatizer-Morphological-Analyzer-Dependency-Parser for Dutch";
+    homepage = "https://languagemachines.github.io/frog";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ roberth ];
+  };
+
+})
diff --git a/pkgs/development/libraries/languagemachines/frogdata.nix b/pkgs/development/libraries/languagemachines/frogdata.nix
deleted file mode 100644
index 76ff3c1f4f18..000000000000
--- a/pkgs/development/libraries/languagemachines/frogdata.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  automake,
-  autoconf,
-  libtool,
-  pkg-config,
-  autoconf-archive,
-}:
-
-let
-  release = lib.importJSON ./release-info/LanguageMachines-frogdata.json;
-in
-
-stdenv.mkDerivation {
-  pname = "frogdata";
-  version = release.version;
-  src = fetchurl {
-    inherit (release) url sha256;
-    name = "frogdata-${release.version}.tar.gz";
-  };
-  nativeBuildInputs = [
-    pkg-config
-    automake
-    autoconf
-  ];
-  buildInputs = [
-    libtool
-    autoconf-archive
-  ];
-
-  preConfigure = ''
-    sh bootstrap.sh
-  '';
-
-  meta = with lib; {
-    description = "Data for Frog, a Tagger-Lemmatizer-Morphological-Analyzer-Dependency-Parser for Dutch";
-    homepage = "https://languagemachines.github.io/frog";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ roberth ];
-  };
-
-}
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index a951cea084b3..6d369dc78f04 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -12,7 +12,7 @@ in
   timblserver = pkgs.timblserver;
   mbt = pkgs.mbt;
   frog = callPackage ./frog.nix { inherit icu; };
-  frogdata = callPackage ./frogdata.nix { };
+  frogdata = pkgs.frogdata;
 
   test = callPackage ./test.nix { };
 }
diff --git a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-frogdata.json b/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-frogdata.json
deleted file mode 100644
index 6ea449387172..000000000000
--- a/pkgs/development/libraries/languagemachines/release-info/LanguageMachines-frogdata.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "0.13",
-  "url": "https://api.github.com/repos/LanguageMachines/frogdata/tarball/v0.13",
-  "sha256": "13mhv8qacl0n20ddl1ay49xi6h2m0a149ya3rrsmaah3x4adb4sg"
-}
