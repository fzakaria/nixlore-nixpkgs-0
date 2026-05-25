From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.veryprettytable: migrate to pyproject
Date: Mon, 25 May 2026 19:35:37 +0000
Message-ID: <524161.patch.70b397a734f4@nixpkgs.nixlore.dev>
In-Reply-To: <524161@nixpkgs.nixlore.dev>
References: <524161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524161/commits/70b397a734f4c6ff740615a860acb39bb15571f4
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/veryprettytable/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/veryprettytable/default.nix b/pkgs/development/python-modules/veryprettytable/default.nix
index 596bb2b30a35..c27262969824 100644
--- a/pkgs/development/python-modules/veryprettytable/default.nix
+++ b/pkgs/development/python-modules/veryprettytable/default.nix
@@ -4,19 +4,22 @@
   fetchPypi,
   termcolor,
   colorama,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "veryprettytable";
   version = "0.8.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1k1rifz8x6qcicmx2is9vgxcj0qb2f5pvzrp7zhmvbmci3yack3f";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     termcolor
     colorama
   ];
