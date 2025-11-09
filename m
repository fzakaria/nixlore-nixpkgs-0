From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygerber: skip failing test on darwin
Date: Sun, 09 Nov 2025 12:46:02 +0000
Message-ID: <460043.patch.6a3505d256aa@nixpkgs.nixlore.dev>
In-Reply-To: <460043@nixpkgs.nixlore.dev>
References: <460043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460043/commits/6a3505d256aab5be0ff2c604c2a3447d3d0cfaf0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygerber/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
index 41484bbede36..fa4a9331517e 100644
--- a/pkgs/development/python-modules/pygerber/default.nix
+++ b/pkgs/development/python-modules/pygerber/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+
   # build-system
   poetry-core,
 
@@ -38,8 +39,6 @@ buildPythonPackage rec {
   version = "2.4.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Argmaster";
     repo = "pygerber";
@@ -92,6 +91,11 @@ buildPythonPackage rec {
     "test/gerberx3/test_language_server/tests.py"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # FileNotFoundError: [Errno 2] No such file or directory: 'open'
+    "test_project_render_with_file_type_tags"
+  ];
+
   pytestFlags = [ "--override-ini=required_plugins=" ];
 
   pythonImportsCheck = [ "pygerber" ];
