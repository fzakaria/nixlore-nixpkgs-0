From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpgme: 1.24.3 -> 2.0.0
Date: Tue, 25 Nov 2025 06:43:08 +0000
Message-ID: <464823.patch.251c0dbfc5ac@nixpkgs.nixlore.dev>
In-Reply-To: <464823@nixpkgs.nixlore.dev>
References: <464823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464823/commits/251c0dbfc5aca84d8afce8241ae8396b588190f5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpgme/default.nix          | 58 +++++++++++++------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
index b260516accd0..1aa561bee793 100644
--- a/pkgs/development/python-modules/gpgme/default.nix
+++ b/pkgs/development/python-modules/gpgme/default.nix
@@ -1,52 +1,72 @@
 {
   autoreconfHook,
   buildPythonPackage,
+  fetchurl,
+  gnupg,
   gpgme,
   lib,
+  libgpg-error,
   setuptools,
   swig,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "gpgme";
-  inherit (gpgme) version src;
+  version = "2.0.0";
   pyproject = true;
 
-  patches = gpgme.patches or [ ];
+  src = fetchurl {
+    url = "mirror://gnupg/gpgmepy/gpgmepy-${version}.tar.bz2";
+    hash = "sha256-B+EmVkj/UdojjJr3oYs/HcewxmtPIacvJ8dLOWzTM20=";
+  };
 
   postPatch = ''
-    substituteInPlace lang/python/setup.py.in \
-      --replace-fail "gpgme_h = '''" "gpgme_h = '${lib.getDev gpgme}/include/gpgme.h'" \
-      --replace-fail "@VERSION@" "${gpgme.version}"
-  '';
-
-  configureFlags = gpgme.configureFlags ++ [
-    "--enable-languages=python"
-  ];
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "swig"' ""
 
-  postConfigure = "
-    cd lang/python
-  ";
-
-  preBuild = ''
-    make copystamp
+    # prevent `packaging.version.InvalidVersion: Invalid version: '2.0.0-unknown'`
+    substituteInPlace autogen.sh \
+      --replace-fail 'tmp="-unknown"' 'tmp=""'
   '';
 
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
     autoreconfHook
+    gpgme # for gpgme-config
+    libgpg-error # for gpg-error-config
     swig
   ];
 
+  preBuild = ''
+    # prevent `error: package directory 'gpg' does not exist`
+    mv src gpg
+  '';
+
   buildInputs = [
     gpgme
+    libgpg-error
   ];
 
   pythonImportsCheck = [ "gpg" ];
 
-  meta = gpgme.meta // {
+  nativeCheckInputs = [
+    gnupg
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    make -C tests
+
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://dev.gnupg.org/source/gpgmepy/browse/master/NEWS;gpgmepy-${version}?as=remarkup";
     description = "Python bindings to the GPGME API of the GnuPG cryptography library";
-    homepage = "https://dev.gnupg.org/source/gpgme/browse/master/lang/python/";
+    homepage = "https://dev.gnupg.org/source/gpgmepy/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.dotlambda ];
   };
 }
