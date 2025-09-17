From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openbabel: move to `by-name`
Date: Wed, 17 Sep 2025 20:06:48 +0000
Message-ID: <443853.patch.add1684d35fe@nixpkgs.nixlore.dev>
In-Reply-To: <443853@nixpkgs.nixlore.dev>
References: <443853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443853/commits/add1684d35fe156b69aaf50b3c6a85e6ed3009e8
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbabel/package.nix         | 84 +++++++++++++++++++
 .../libraries/openbabel/default.nix           | 84 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 84 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/op/openbabel/package.nix
 delete mode 100644 pkgs/development/libraries/openbabel/default.nix

diff --git a/pkgs/by-name/op/openbabel/package.nix b/pkgs/by-name/op/openbabel/package.nix
new file mode 100644
index 000000000000..8bad13e512a0
--- /dev/null
+++ b/pkgs/by-name/op/openbabel/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  perl,
+  zlib,
+  libxml2,
+  eigen,
+  python3,
+  cairo,
+  pkg-config,
+  swig,
+  rapidjson,
+  boost,
+  maeparser,
+  coordgenlibs,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openbabel";
+  version = "unstable-06-12-23";
+
+  src = fetchFromGitHub {
+    owner = "openbabel";
+    repo = pname;
+    rev = "32cf131444c1555c749b356dab44fb9fe275271f";
+    hash = "sha256-V0wrZVrojCZ9Knc5H6cPzPoYWVosRZ6Sn4PX+UFEfHY=";
+  };
+
+  postPatch = ''
+    sed '1i#include <ctime>' -i include/openbabel/obutil.h # gcc12
+  '';
+
+  buildInputs = [
+    perl
+    zlib
+    libxml2
+    eigen
+    python3
+    cairo
+    rapidjson
+    boost
+    maeparser
+    coordgenlibs
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    swig
+    pkg-config
+  ];
+
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      "-DRUN_SWIG=ON"
+      "-DPYTHON_BINDINGS=ON"
+      "-DPYTHON_INSTDIR=$out/${python3.sitePackages}"
+    )
+  '';
+
+  # Setuptools only accepts PEP 440 version strings. The "unstable" identifier
+  # can not be used. Instead we pretend to be the 3.2 beta release.
+  postFixup = ''
+    cat << EOF > $out/${python3.sitePackages}/setup.py
+    from setuptools import setup
+
+    setup(
+        name = 'pyopenbabel',
+        version = '3.2b1',
+        packages = ['openbabel'],
+        package_data = {'openbabel' : ['_openbabel.so']}
+    )
+    EOF
+  '';
+
+  meta = with lib; {
+    description = "Toolbox designed to speak the many languages of chemical data";
+    homepage = "http://openbabel.org";
+    platforms = platforms.all;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ danielbarter ];
+  };
+}
diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
deleted file mode 100644
index 8bad13e512a0..000000000000
--- a/pkgs/development/libraries/openbabel/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  perl,
-  zlib,
-  libxml2,
-  eigen,
-  python3,
-  cairo,
-  pkg-config,
-  swig,
-  rapidjson,
-  boost,
-  maeparser,
-  coordgenlibs,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openbabel";
-  version = "unstable-06-12-23";
-
-  src = fetchFromGitHub {
-    owner = "openbabel";
-    repo = pname;
-    rev = "32cf131444c1555c749b356dab44fb9fe275271f";
-    hash = "sha256-V0wrZVrojCZ9Knc5H6cPzPoYWVosRZ6Sn4PX+UFEfHY=";
-  };
-
-  postPatch = ''
-    sed '1i#include <ctime>' -i include/openbabel/obutil.h # gcc12
-  '';
-
-  buildInputs = [
-    perl
-    zlib
-    libxml2
-    eigen
-    python3
-    cairo
-    rapidjson
-    boost
-    maeparser
-    coordgenlibs
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    swig
-    pkg-config
-  ];
-
-  preConfigure = ''
-    cmakeFlagsArray+=(
-      "-DRUN_SWIG=ON"
-      "-DPYTHON_BINDINGS=ON"
-      "-DPYTHON_INSTDIR=$out/${python3.sitePackages}"
-    )
-  '';
-
-  # Setuptools only accepts PEP 440 version strings. The "unstable" identifier
-  # can not be used. Instead we pretend to be the 3.2 beta release.
-  postFixup = ''
-    cat << EOF > $out/${python3.sitePackages}/setup.py
-    from setuptools import setup
-
-    setup(
-        name = 'pyopenbabel',
-        version = '3.2b1',
-        packages = ['openbabel'],
-        package_data = {'openbabel' : ['_openbabel.so']}
-    )
-    EOF
-  '';
-
-  meta = with lib; {
-    description = "Toolbox designed to speak the many languages of chemical data";
-    homepage = "http://openbabel.org";
-    platforms = platforms.all;
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ danielbarter ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aadc120ac4ff..8da1d3633e10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8489,8 +8489,6 @@ with pkgs;
 
   openal = openalSoft;
 
-  openbabel = callPackage ../development/libraries/openbabel { };
-
   opencascade-occt_7_6 = opencascade-occt.overrideAttrs rec {
     pname = "opencascade-occt";
     version = "7.6.2";
