From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wxpython: enable tests
Date: Fri, 28 Nov 2025 13:09:10 +0000
Message-ID: <465935.patch.8a95cd2b0ce1@nixpkgs.nixlore.dev>
In-Reply-To: <465935@nixpkgs.nixlore.dev>
References: <465935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465935/commits/8a95cd2b0ce18baeebbf35bf98be05a6379421da
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wxpython/4.2.nix           | 52 ++++++++++++++++---
 1 file changed, 44 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 6346fefa0014..68bee00914d6 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -38,6 +38,12 @@
   numpy,
   pillow,
   six,
+
+  # checks
+  py,
+  pytest,
+  pytest-forked,
+  xvfb-run,
 }:
 
 buildPythonPackage rec {
@@ -64,7 +70,8 @@ buildPythonPackage rec {
   postPatch = ''
     ln -s ${lib.getExe buildPackages.waf} bin/waf
     substituteInPlace build.py \
-      --replace-fail "distutils.dep_util" "setuptools.modified"
+      --replace-fail "distutils.dep_util" "setuptools.modified" \
+      --replace-fail "runcmd(cmd, fatal=False)" "runcmd(cmd, fatal=True)" # fail when pytest reports errors
   '';
 
   nativeBuildInputs = [
@@ -102,6 +109,13 @@ buildPythonPackage rec {
     six
   ];
 
+  nativeCheckInputs = [
+    py # py must be ordered before pytest (see https://github.com/pytest-dev/pytest-forked/issues/88)
+    pytest
+    pytest-forked
+    xvfb-run
+  ];
+
   wafPath = "bin/waf";
 
   buildPhase = ''
@@ -124,13 +138,35 @@ buildPythonPackage rec {
     runHook postInstall
   '';
 
-  checkPhase = ''
-    runHook preCheck
-
-    ${python.interpreter} build.py -v test
-
-    runHook postCheck
-  '';
+  # The majority of the tests require a graphical environment, but xvfb-run is available only on Linux.
+  # Tests on aarch64-linux fail randomly on OfBorg.
+  doCheck = stdenv.hostPlatform.isx86_64 && stdenv.hostPlatform.isLinux;
+
+  checkPhase =
+    let
+      # Some tests appear to be incompatible with xvfb-run.
+      skippedTests = [
+        "dirdlg"
+        "display"
+        "filectrl"
+        "filedlg"
+        "filedlgcustomize"
+        "frame"
+        "glcanvas"
+        "pickers"
+        "windowid"
+      ];
+      testArguments = lib.concatMapStringsSep " " (
+        test: "--ignore unittests/test_${test}.py"
+      ) skippedTests;
+    in
+    ''
+      runHook preCheck
+
+      HOME=$(mktemp -d) xvfb-run ${python.interpreter} build.py -v --extra_pytest='${testArguments}' test
+
+      runHook postCheck
+    '';
 
   meta = with lib; {
     changelog = "https://github.com/wxWidgets/Phoenix/blob/wxPython-${version}/CHANGES.rst";
