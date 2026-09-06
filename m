From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] visidata: cleanup
Date: Sun, 06 Sep 2026 19:30:06 +0000
Message-ID: <560652.patch.40e5b8c6053f@nixpkgs.nixlore.dev>
In-Reply-To: <560652@nixpkgs.nixlore.dev>
References: <560652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560652/commits/40e5b8c6053faac97fbdb7a5a04a8e3e442fa1b7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visidata/package.nix | 45 +++++++++++++++++-----------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
index a3e96a0d0150..871859af4ce4 100644
--- a/pkgs/by-name/vi/visidata/package.nix
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -1,27 +1,36 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
+
+  # dependencies
+  xclip,
+
+  # tests
+  versionCheckHook,
+
   withPcap ? true,
   withXclip ? stdenv.hostPlatform.isLinux,
-  xclip,
-  testers,
-  visidata,
-  stdenv,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "visidata";
   version = "3.4";
-  format = "setuptools";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "saulpw";
     repo = "visidata";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-h5utXfafQP6uZ7vXQAYXfV26y0qHbk6vulPl6DXbVX4=";
   };
 
-  propagatedBuildInputs =
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies =
     with python3Packages;
     [
       # from visidata/requirements.txt
@@ -32,6 +41,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       lxml
       openpyxl
       xlrd
+      standard-mailcap
       xlwt
       h5py
       psycopg2
@@ -84,14 +94,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
         dnslib
       ]
     )
-    ++ lib.optional withXclip xclip;
+    ++ lib.optionals withXclip [
+      xclip
+    ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
 
   # check phase uses the output bin, which is not possible when cross-compiling
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  checkPhase = ''
-    runHook preCheck
-
+  preCheck = ''
     # disable some tests which require access to the network
     rm tests/load-http-flaky.vd       # http
     rm tests/messenger-nosave.vd      # dns
@@ -103,8 +117,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     patchShebangs tests/
     substituteInPlace tests/test-vdx.sh --replace-fail "bin/vd" "$out/bin/vd"
     bash dev/test.sh
-    runHook postCheck
   '';
+
   postInstall = ''
     python dev/zsh-completion.py
     install -Dm644 _visidata -t $out/share/zsh/site-functions
@@ -112,11 +126,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "visidata" ];
 
-  passthru.tests.version = testers.testVersion {
-    package = visidata;
-    version = "v${finalAttrs.version}";
-  };
-
   meta = {
     description = "Interactive terminal multitool for tabular data";
     mainProgram = "visidata";
@@ -126,6 +135,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       markus1189
     ];
     homepage = "https://visidata.org/";
-    changelog = "https://github.com/saulpw/visidata/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/saulpw/visidata/blob/${finalAttrs.src.rev}/CHANGELOG.md";
   };
 })
