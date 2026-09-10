From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] automake{,116x}: move to by-name, automake118x: make alias
Date: Thu, 10 Sep 2026 14:47:43 +0000
Message-ID: <561937.patch.0d4067d2bd93@nixpkgs.nixlore.dev>
In-Reply-To: <561937@nixpkgs.nixlore.dev>
References: <561937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561937/commits/0d4067d2bd93330b0fb3fabc48214cf995606598
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of a general movement towards using by-name where possible. this is
preparation for nixpkgs-vet disliking introducing the
soon-to-be-introduced `automake119x` outside of by-name.

since we have one primary automake version at any given time, we
decided to make the "main" version just be filed as `automake` and then
just make `automake118x` an alias for it.
---
 pkgs/by-name/au/automake/package.nix          | 53 ++++++++++++++++++
 pkgs/by-name/au/automake/setup-hook.sh        |  5 ++
 pkgs/by-name/au/automake116x/package.nix      | 54 +++++++++++++++++++
 .../tools/misc/automake/automake-1.16.x.nix   | 53 ------------------
 .../tools/misc/automake/automake-1.18.x.nix   | 53 ------------------
 .../tools/misc/automake/setup-hook.sh         |  5 --
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  6 ---
 8 files changed, 113 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/au/automake/package.nix
 create mode 100644 pkgs/by-name/au/automake/setup-hook.sh
 create mode 100644 pkgs/by-name/au/automake116x/package.nix
 delete mode 100644 pkgs/development/tools/misc/automake/automake-1.16.x.nix
 delete mode 100644 pkgs/development/tools/misc/automake/automake-1.18.x.nix
 delete mode 100644 pkgs/development/tools/misc/automake/setup-hook.sh

diff --git a/pkgs/by-name/au/automake/package.nix b/pkgs/by-name/au/automake/package.nix
new file mode 100644
index 000000000000..1149cf78bde1
--- /dev/null
+++ b/pkgs/by-name/au/automake/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  autoconf,
+  updateAutotoolsGnuConfigScriptsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "automake";
+  version = "1.18.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/automake/automake-${finalAttrs.version}.tar.xz";
+    hash = "sha256-FoqjYyeDUbia9WaERI9SWlvOUHnQtoQr2RD90/FkaIc=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    autoconf
+    perl
+  ];
+  buildInputs = [ autoconf ];
+
+  setupHook = ./setup-hook.sh;
+
+  doCheck = false; # takes _a lot_ of time, fails 3 out of 2698 tests, all seem to be related to paths
+  doInstallCheck = false; # runs the same thing, fails the same tests
+
+  # The test suite can run in parallel.
+  enableParallelBuilding = true;
+
+  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
+  # "fixed" path in generated files!
+  dontPatchShebangs = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    branch = "1.18";
+    homepage = "https://www.gnu.org/software/automake/";
+    description = "GNU standard-compliant makefile generator";
+    license = lib.licenses.gpl2Plus;
+    longDescription = ''
+      GNU Automake is a tool for automatically generating
+      `Makefile.in' files compliant with the GNU Coding
+      Standards.  Automake requires the use of Autoconf.
+    '';
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/au/automake/setup-hook.sh b/pkgs/by-name/au/automake/setup-hook.sh
new file mode 100644
index 000000000000..292632b7cbce
--- /dev/null
+++ b/pkgs/by-name/au/automake/setup-hook.sh
@@ -0,0 +1,5 @@
+addAclocals () {
+    addToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
+}
+
+addEnvHooks "$hostOffset" addAclocals
diff --git a/pkgs/by-name/au/automake116x/package.nix b/pkgs/by-name/au/automake116x/package.nix
new file mode 100644
index 000000000000..c9444f1a5f13
--- /dev/null
+++ b/pkgs/by-name/au/automake116x/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  autoconf,
+  automake,
+  updateAutotoolsGnuConfigScriptsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "automake";
+  version = "1.16.5";
+
+  src = fetchurl {
+    url = "mirror://gnu/automake/automake-${finalAttrs.version}.tar.xz";
+    hash = "sha256-8B1YzW2dd/vcqetLvV6tGYgij9tz1veiAfX41rEYtGk=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    autoconf
+    perl
+  ];
+  buildInputs = [ autoconf ];
+
+  inherit (automake) setupHook;
+
+  doCheck = false; # takes _a lot_ of time, fails 3 out of 2698 tests, all seem to be related to paths
+  doInstallCheck = false; # runs the same thing, fails the same tests
+
+  # The test suite can run in parallel.
+  enableParallelBuilding = true;
+
+  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
+  # "fixed" path in generated files!
+  dontPatchShebangs = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    branch = "1.16";
+    homepage = "https://www.gnu.org/software/automake/";
+    description = "GNU standard-compliant makefile generator";
+    license = lib.licenses.gpl2Plus;
+    longDescription = ''
+      GNU Automake is a tool for automatically generating
+      `Makefile.in' files compliant with the GNU Coding
+      Standards.  Automake requires the use of Autoconf.
+    '';
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/tools/misc/automake/automake-1.16.x.nix b/pkgs/development/tools/misc/automake/automake-1.16.x.nix
deleted file mode 100644
index 11ca834015a7..000000000000
--- a/pkgs/development/tools/misc/automake/automake-1.16.x.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  autoconf,
-  updateAutotoolsGnuConfigScriptsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "automake";
-  version = "1.16.5";
-
-  src = fetchurl {
-    url = "mirror://gnu/automake/automake-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8B1YzW2dd/vcqetLvV6tGYgij9tz1veiAfX41rEYtGk=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-    autoconf
-    perl
-  ];
-  buildInputs = [ autoconf ];
-
-  setupHook = ./setup-hook.sh;
-
-  doCheck = false; # takes _a lot_ of time, fails 3 out of 2698 tests, all seem to be related to paths
-  doInstallCheck = false; # runs the same thing, fails the same tests
-
-  # The test suite can run in parallel.
-  enableParallelBuilding = true;
-
-  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-
-  __structuredAttrs = true;
-
-  meta = {
-    branch = "1.16";
-    homepage = "https://www.gnu.org/software/automake/";
-    description = "GNU standard-compliant makefile generator";
-    license = lib.licenses.gpl2Plus;
-    longDescription = ''
-      GNU Automake is a tool for automatically generating
-      `Makefile.in' files compliant with the GNU Coding
-      Standards.  Automake requires the use of Autoconf.
-    '';
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/tools/misc/automake/automake-1.18.x.nix b/pkgs/development/tools/misc/automake/automake-1.18.x.nix
deleted file mode 100644
index 1149cf78bde1..000000000000
--- a/pkgs/development/tools/misc/automake/automake-1.18.x.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  autoconf,
-  updateAutotoolsGnuConfigScriptsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "automake";
-  version = "1.18.1";
-
-  src = fetchurl {
-    url = "mirror://gnu/automake/automake-${finalAttrs.version}.tar.xz";
-    hash = "sha256-FoqjYyeDUbia9WaERI9SWlvOUHnQtoQr2RD90/FkaIc=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-    autoconf
-    perl
-  ];
-  buildInputs = [ autoconf ];
-
-  setupHook = ./setup-hook.sh;
-
-  doCheck = false; # takes _a lot_ of time, fails 3 out of 2698 tests, all seem to be related to paths
-  doInstallCheck = false; # runs the same thing, fails the same tests
-
-  # The test suite can run in parallel.
-  enableParallelBuilding = true;
-
-  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-
-  __structuredAttrs = true;
-
-  meta = {
-    branch = "1.18";
-    homepage = "https://www.gnu.org/software/automake/";
-    description = "GNU standard-compliant makefile generator";
-    license = lib.licenses.gpl2Plus;
-    longDescription = ''
-      GNU Automake is a tool for automatically generating
-      `Makefile.in' files compliant with the GNU Coding
-      Standards.  Automake requires the use of Autoconf.
-    '';
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/tools/misc/automake/setup-hook.sh b/pkgs/development/tools/misc/automake/setup-hook.sh
deleted file mode 100644
index 292632b7cbce..000000000000
--- a/pkgs/development/tools/misc/automake/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-addAclocals () {
-    addToSearchPathWithCustomDelimiter : ACLOCAL_PATH $1/share/aclocal
-}
-
-addEnvHooks "$hostOffset" addAclocals
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a18ed814e3c1..3d1268e008b7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -376,6 +376,7 @@ mapAliases {
   autoconf264 = throw "'autoconf264' has been removed in favor of 'autoconf'"; # Added 2025-07-21
   autoconf271 = throw "'autoconf271' has been removed in favor of 'autoconf'"; # Added 2026-03-29
   automake111x = throw "'automake111x' has been removed in favor of 'automake'"; # Added 2025-07-21
+  automake118x = automake; # Added 2026-09-10
   autopanosiftc = throw "'autopanosiftc' has been removed, as it is unmaintained upstream"; # Added 2025-10-07
   autoreconfHook264 = throw "'autoreconfHook264' has been removed in favor of 'autoreconfHook'"; # Added 2025-07-21
   autoreconfHook271 = throw "'autoreconfHook271' has been removed in favor of 'autoreconfHook'"; # Added 2026-03-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef92d1d03e96..1962edb5fad5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4674,12 +4674,6 @@ with pkgs;
   electron-bin = electron_43-bin;
   electron-chromedriver = electron-chromedriver_43;
 
-  automake = automake118x;
-
-  automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
-
-  automake118x = callPackage ../development/tools/misc/automake/automake-1.18.x.nix { };
-
   bandit = with python3Packages; toPythonApplication bandit;
 
   bazel = bazel_7;
