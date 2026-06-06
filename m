From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.betacode: migrate to pyproject
Date: Sat, 06 Jun 2026 09:28:51 +0000
Message-ID: <528732.patch.b6c933b726fb@nixpkgs.nixlore.dev>
In-Reply-To: <528732@nixpkgs.nixlore.dev>
References: <528732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528732/commits/b6c933b726fb11486442a2a454f71e52d44d1eb2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betacode/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/betacode/default.nix b/pkgs/development/python-modules/betacode/default.nix
index 24931f25029c..080098c13eb1 100644
--- a/pkgs/development/python-modules/betacode/default.nix
+++ b/pkgs/development/python-modules/betacode/default.nix
@@ -1,6 +1,7 @@
 {
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   pygtrie,
   isPy3k,
   lib,
@@ -8,15 +9,16 @@
 buildPythonPackage rec {
   pname = "betacode";
   version = "1.0";
-  format = "setuptools";
+  pyproject = true;
   src = fetchPypi {
     inherit pname version;
     sha256 = "0s84kd9vblbjz61q7zchx64a6hmdqb4lillna5ryh0g9ij76g6r5";
   };
+  build-system = [ setuptools ];
   preBuild = "echo > README.rst";
   # setup.py uses a python3 os.path.join
   disabled = !isPy3k;
-  propagatedBuildInputs = [ pygtrie ];
+  dependencies = [ pygtrie ];
   meta = {
     homepage = "https://github.com/matgrioni/betacode";
     description = "Small python package to flexibly convert from betacode to unicode and back";
