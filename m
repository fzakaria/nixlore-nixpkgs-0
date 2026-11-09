From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.swh-scanner: 0.8.3 -> 0.9.0
Date: Mon, 09 Nov 2026 21:27:16 +0000
Message-ID: <585705.patch.eaeb8cb6439d@nixpkgs.nixlore.dev>
In-Reply-To: <585705@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705/commits/eaeb8cb6439dfbf99ef9d2e50db68947004562bf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-scanner/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
index 9423d307eb10..56933874073b 100644
--- a/pkgs/development/python-modules/swh-scanner/default.nix
+++ b/pkgs/development/python-modules/swh-scanner/default.nix
@@ -6,8 +6,9 @@
   pythonAtLeast,
 
   # build-system
-  setuptools,
-  setuptools-scm,
+  hatchling,
+  hatch-requirements-txt,
+  hatch-vcs,
 
   # dependencies
   flask,
@@ -31,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-scanner";
-  version = "0.8.3";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -40,12 +41,13 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-scanner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-baUUuYFapBD7iuDaDP8CSR9f4glVZcS5qBpZddVf7z8=";
+    hash = "sha256-0I9v4Hae/+UhttLVF5Kw4204M4ZJ1awL6mrnCNzuLwQ=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatchling
+    hatch-requirements-txt
+    hatch-vcs
   ];
 
   dependencies = [
