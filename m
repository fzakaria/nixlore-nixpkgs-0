From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beets: 2.14.1 -> 2.15.0
Date: Sun, 06 Dec 2026 23:12:46 +0000
Message-ID: <598499.patch.28f628158434@nixpkgs.nixlore.dev>
In-Reply-To: <598499@nixpkgs.nixlore.dev>
References: <598499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598499/commits/28f628158434846cbd6503dadba2414c9e2bb79c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/beets/compare/v2.14.1...v2.15.0
---
 pkgs/development/python-modules/beets/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 90f39311dae3..43ea4304fa78 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -93,6 +93,7 @@
   pytest-cov-stub,
   pytest-factoryboy,
   pytest-flask,
+  pytest-xdist,
   mock,
   py7zr,
   rarfile,
@@ -115,12 +116,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets";
-  version = "2.14.1";
+  version = "2.15.0";
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "beets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-elKifMiy0uYPkoIVedqpL7QSjLBKIHz5CIEylVmsTxk=";
+    hash = "sha256-HXhlgqSxJOYYCSfBBByvay8lQEDj1gdDirVR0f0P4Pw=";
   };
   pyproject = true;
 
@@ -191,6 +192,7 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
     pytest-factoryboy
     pytest-flask
+    pytest-xdist
     mock
     py7zr
     rarfile
@@ -202,6 +204,11 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.finalPackage.passthru.plugins.wrapperBins;
 
+  # The test suite is not safe to run in parallel, see:
+  # https://github.com/beetbox/beets/issues/7251
+  dontUsePytestXdist = true;
+  pytestFlags = [ "--numprocesses=0" ];
+
   inherit doCheck;
 
   __darwinAllowLocalNetworking = true;
@@ -212,6 +219,9 @@ buildPythonPackage (finalAttrs: {
     #   raise Empty
     #   _queue.Empty
     "test/plugins/test_bpd.py"
+    # Requires sphinx, which we don't want to add until upstream will support
+    # sphinx 9, see: https://github.com/beetbox/beets/issues/6406
+    "test/extra/test_release.py"
   ];
   disabledTests = extraDisabledTests ++ [
     # touches network
