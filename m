From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-codspeed: clean up dependencies
Date: Sat, 01 Nov 2025 03:43:08 +0000
Message-ID: <457433.patch.f757f69a9e8b@nixpkgs.nixlore.dev>
In-Reply-To: <457433@nixpkgs.nixlore.dev>
References: <457433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457433/commits/f757f69a9e8b0eef75f7394f69f3fc97d86c75ad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-codspeed/default.nix        | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-codspeed/default.nix b/pkgs/development/python-modules/pytest-codspeed/default.nix
index 0de2195da0fc..4b3eebde0119 100644
--- a/pkgs/development/python-modules/pytest-codspeed/default.nix
+++ b/pkgs/development/python-modules/pytest-codspeed/default.nix
@@ -3,9 +3,6 @@
   buildPythonPackage,
   cffi,
   fetchFromGitHub,
-  filelock,
-  hatchling,
-  importlib-metadata,
   pytest-benchmark,
   pytest-cov-stub,
   pytest-xdist,
@@ -44,16 +41,16 @@ buildPythonPackage rec {
     popd
   '';
 
-  build-system = [ hatchling ];
+  build-system = [
+    cffi
+    setuptools
+  ];
 
   buildInputs = [ pytest ];
 
   dependencies = [
     cffi
-    filelock
-    importlib-metadata
     rich
-    setuptools
   ];
 
   optional-dependencies = {
