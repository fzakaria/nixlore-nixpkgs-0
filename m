From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyfaidx: 0.9.0.3 -> 0.9.0.4
Date: Wed, 06 May 2026 21:12:04 +0000
Message-ID: <517438.patch.76cfa3bb2eb8@nixpkgs.nixlore.dev>
In-Reply-To: <517438@nixpkgs.nixlore.dev>
References: <517438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517438/commits/76cfa3bb2eb8f71a460897c9b85d1a7ef81ae55a
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfaidx/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
index a87c464922d6..6f589be0b251 100644
--- a/pkgs/development/python-modules/pyfaidx/default.nix
+++ b/pkgs/development/python-modules/pyfaidx/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyfaidx";
-  version = "0.9.0.3";
+  version = "0.9.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mdshw5";
     repo = "pyfaidx";
     tag = "v${version}";
-    hash = "sha256-R8k1h2FAlA/6eTJqH/Z2jHAyis2w5VDd1LcyE1hgbFc=";
+    hash = "sha256-hefRqpI9xzlfdUbr8mpQ6I1+EGAmS50f28avbtRMlSk=";
   };
 
   build-system = [
@@ -45,9 +45,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyfaidx" ];
 
-  preCheck = ''
-    bgzip --keep tests/data/genes.fasta
-  '';
+  # Require a network access to download test files
+  doCheck = false;
 
   meta = {
     description = "Python classes for indexing, retrieval, and in-place modification of FASTA files using a samtools compatible index";
