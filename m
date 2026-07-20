From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.grip: migrate to pyproject
Date: Mon, 20 Jul 2026 12:34:25 +0000
Message-ID: <543835.patch.63536a698f7c@nixpkgs.nixlore.dev>
In-Reply-To: <543835@nixpkgs.nixlore.dev>
References: <543835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543835/commits/63536a698f7cbe8dbd88776025a071a2860872e2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grip/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grip/default.nix b/pkgs/development/python-modules/grip/default.nix
index 1a689426877d..0177921aab79 100644
--- a/pkgs/development/python-modules/grip/default.nix
+++ b/pkgs/development/python-modules/grip/default.nix
@@ -4,6 +4,7 @@
   fetchpatch,
   # Python bits:
   buildPythonPackage,
+  setuptools,
   pytest,
   responses,
   docopt,
@@ -18,7 +19,7 @@
 buildPythonPackage rec {
   pname = "grip";
   version = "4.6.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joeyespo";
@@ -36,12 +37,14 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pytest
     responses
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     docopt
     flask
     markdown
