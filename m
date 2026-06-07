From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clf: migrate to pyproject
Date: Sun, 07 Jun 2026 07:52:56 +0000
Message-ID: <529050.patch.9138149da4b4@nixpkgs.nixlore.dev>
In-Reply-To: <529050@nixpkgs.nixlore.dev>
References: <529050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529050/commits/9138149da4b4aa81e286fcc02add88f439020c11
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clf/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clf/default.nix b/pkgs/development/python-modules/clf/default.nix
index de884a48b30f..27964a87d6cd 100644
--- a/pkgs/development/python-modules/clf/default.nix
+++ b/pkgs/development/python-modules/clf/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   docopt,
   requests,
   pygments,
@@ -10,18 +11,20 @@
 buildPythonPackage rec {
   pname = "clf";
   version = "0.5.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "abc919a1e99667f32fdde15dfb4bc527dbe22cf86a17acb78a449d7f2dfe937e";
   };
 
+  build-system = [ setuptools ];
+
   patchPhase = ''
     sed -i 's/==/>=/' requirements.txt
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     docopt
     requests
     pygments
