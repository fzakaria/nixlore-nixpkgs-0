From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hepmc3: migrate to by-name
Date: Thu, 07 May 2026 22:13:55 +0000
Message-ID: <517825.patch.78cf3d3a48e6@nixpkgs.nixlore.dev>
In-Reply-To: <517825@nixpkgs.nixlore.dev>
References: <517825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517825/commits/78cf3d3a48e6b452585478e0f9f9809f47235b50
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hepmc3/package.nix            | 72 +++++++++++++++++++
 .../libraries/physics/hepmc3/default.nix      | 70 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 72 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/he/hepmc3/package.nix
 delete mode 100644 pkgs/development/libraries/physics/hepmc3/default.nix

diff --git a/pkgs/by-name/he/hepmc3/package.nix b/pkgs/by-name/he/hepmc3/package.nix
new file mode 100644
index 000000000000..489cf63c14f6
--- /dev/null
+++ b/pkgs/by-name/he/hepmc3/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  coreutils,
+  root,
+  enablePython ? false,
+  python ? null,
+}:
+
+assert enablePython -> python != null;
+
+let
+  pythonVersion = with lib.versions; "${major python.version}${minor python.version}";
+  # ensure that root is built with the same python interpreter, as it links against numpy
+  root_py = if enablePython then root.override { python3 = python; } else root;
+in
+
+stdenv.mkDerivation rec {
+  pname = "hepmc3";
+  version = "3.3.1";
+
+  src = fetchurl {
+    url = "https://hepmc.web.cern.ch/hepmc/releases/HepMC3-${version}.tar.gz";
+    sha256 = "sha256-CCQBYLDyjcMpOqTWHOZeLWfNWXrPb6ykOfLkZiX355M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optional enablePython python.pkgs.pythonImportsCheckHook;
+
+  buildInputs = [
+    root_py
+  ]
+  ++ lib.optional enablePython python;
+
+  # error: invalid version number in 'MACOSX_DEPLOYMENT_TARGET=11.0'
+  preConfigure =
+    lib.optionalString
+      (stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11")
+      ''
+        MACOSX_DEPLOYMENT_TARGET=10.16
+      '';
+
+  cmakeFlags = [
+    "-DHEPMC3_CXX_STANDARD=17"
+    "-DHEPMC3_ENABLE_PYTHON=${if enablePython then "ON" else "OFF"}"
+  ]
+  ++ lib.optionals enablePython [
+    "-DHEPMC3_PYTHON_VERSIONS=${if python.isPy3k then "3.X" else "2.X"}"
+    "-DHEPMC3_Python_SITEARCH${pythonVersion}=${placeholder "out"}/${python.sitePackages}"
+  ];
+
+  postInstall = ''
+    substituteInPlace "$out"/bin/HepMC3-config \
+      --replace-fail '$(greadlink' '$(${coreutils}/bin/readlink' \
+      --replace-fail '$(readlink' '$(${coreutils}/bin/readlink'
+  '';
+
+  pythonImportsCheck = [ "pyHepMC3" ];
+
+  meta = {
+    description = "HepMC package is an object oriented, C++ event record for High Energy Physics Monte Carlo generators and simulation";
+    mainProgram = "HepMC3-config";
+    license = lib.licenses.gpl3;
+    homepage = "http://hepmc.web.cern.ch/hepmc/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
deleted file mode 100644
index ddced644e357..000000000000
--- a/pkgs/development/libraries/physics/hepmc3/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  coreutils,
-  python,
-  root,
-}:
-
-let
-  pythonVersion = with lib.versions; "${major python.version}${minor python.version}";
-  withPython = python != null;
-  # ensure that root is built with the same python interpreter, as it links against numpy
-  root_py = if withPython then root.override { python3 = python; } else root;
-in
-
-stdenv.mkDerivation rec {
-  pname = "hepmc3";
-  version = "3.3.1";
-
-  src = fetchurl {
-    url = "https://hepmc.web.cern.ch/hepmc/releases/HepMC3-${version}.tar.gz";
-    sha256 = "sha256-CCQBYLDyjcMpOqTWHOZeLWfNWXrPb6ykOfLkZiX355M=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optional withPython python.pkgs.pythonImportsCheckHook;
-
-  buildInputs = [
-    root_py
-  ]
-  ++ lib.optional withPython python;
-
-  # error: invalid version number in 'MACOSX_DEPLOYMENT_TARGET=11.0'
-  preConfigure =
-    lib.optionalString
-      (stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11")
-      ''
-        MACOSX_DEPLOYMENT_TARGET=10.16
-      '';
-
-  cmakeFlags = [
-    "-DHEPMC3_CXX_STANDARD=17"
-    "-DHEPMC3_ENABLE_PYTHON=${if withPython then "ON" else "OFF"}"
-  ]
-  ++ lib.optionals withPython [
-    "-DHEPMC3_PYTHON_VERSIONS=${if python.isPy3k then "3.X" else "2.X"}"
-    "-DHEPMC3_Python_SITEARCH${pythonVersion}=${placeholder "out"}/${python.sitePackages}"
-  ];
-
-  postInstall = ''
-    substituteInPlace "$out"/bin/HepMC3-config \
-      --replace-fail '$(greadlink' '$(${coreutils}/bin/readlink' \
-      --replace-fail '$(readlink' '$(${coreutils}/bin/readlink'
-  '';
-
-  pythonImportsCheck = [ "pyHepMC3" ];
-
-  meta = {
-    description = "HepMC package is an object oriented, C++ event record for High Energy Physics Monte Carlo generators and simulation";
-    mainProgram = "HepMC3-config";
-    license = lib.licenses.gpl3;
-    homepage = "http://hepmc.web.cern.ch/hepmc/";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4a4d6f11230..52883b0fdc42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11638,10 +11638,6 @@ with pkgs;
 
   ### SCIENCE / PHYSICS
 
-  hepmc3 = callPackage ../development/libraries/physics/hepmc3 {
-    python = null;
-  };
-
   yoda-with-root = lowPrio (
     yoda.override {
       withRootSupport = true;
