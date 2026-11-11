From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doitlive: cleanup, adopt, and enable tests
Date: Wed, 11 Nov 2026 02:57:38 +0000
Message-ID: <586533.patch.e07eea802628@nixpkgs.nixlore.dev>
In-Reply-To: <586533@nixpkgs.nixlore.dev>
References: <586533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586533/commits/e07eea8026288e60750ab3c3ca01d4f450b3cd55
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Grok 4.7)
---
 pkgs/by-name/do/doitlive/package.nix | 41 ++++++++++++++++++++++------
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index 8bc83131eb96..92ef3fc9a517 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -1,7 +1,11 @@
 {
   lib,
+  bash,
+  fetchFromGitHub,
+  git,
   python3Packages,
-  fetchPypi,
+  which,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -9,11 +13,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "5.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-dYelfAT6dHGOdstGIvme9rdi8chh0MHC+EOra+xT0GM=";
+  src = fetchFromGitHub {
+    owner = "sloria";
+    repo = "doitlive";
+    tag = finalAttrs.version;
+    hash = "sha256-3dihv/Nfs91Et2el0MxIy9mfrDWC6Dck+//g0uLVPlc=";
   };
 
+  postPatch = ''
+    # The recorder test runs this shell.
+    substituteInPlace tests/test_doitlive.py \
+      --replace-fail /bin/bash ${lib.getExe bash}
+  '';
+
   build-system = with python3Packages; [ flit-core ];
 
   dependencies = with python3Packages; [
@@ -22,15 +34,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
     click-didyoumean
   ];
 
-  # disable tests (too many failures)
-  doCheck = false;
+  nativeCheckInputs = [
+    git
+    which
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
+    ipython
+    pytestCheckHook
+  ]);
+
+  # Playback opens /dev/tty, which the sandbox does not provide.
+  # Upstream skips that path when CI is set.
+  env.CI = "1";
+
+  pythonImportsCheck = [ "doitlive" ];
 
   meta = {
     description = "Tool for live presentations in the terminal";
     homepage = "https://github.com/sloria/doitlive";
-    changelog = "https://github.com/sloria/doitlive/blob/${finalAttrs.version}/CHANGELOG.rst";
+    changelog = "https://github.com/sloria/doitlive/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "doitlive";
   };
 })
