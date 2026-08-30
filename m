From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] python3Packages.sphinxcontrib-nwdiag: migrate to pyproject
Date: Sun, 30 Aug 2026 12:07:56 +0000
Message-ID: <557994.patch.7d8513c31e27@nixpkgs.nixlore.dev>
In-Reply-To: <557994@nixpkgs.nixlore.dev>
References: <557994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557994/commits/7d8513c31e27a131dfb4edffcd05af4426f0de44
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/sphinxcontrib-nwdiag/default.nix        | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix b/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix
index 88686ea76435..a87cc135e582 100644
--- a/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-nwdiag/default.nix
@@ -3,6 +3,7 @@
   blockdiag,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   nwdiag,
   sphinx,
 }:
@@ -10,14 +11,16 @@
 buildPythonPackage rec {
   pname = "sphinxcontrib-nwdiag";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-bula1DutRv6NwfZRhciZfLHRZmXu42p+qvbeExN/+Fk=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     blockdiag
     nwdiag
     sphinx
