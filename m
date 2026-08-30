From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.sphinxcontrib-seqdiag: migrate to pyproject
Date: Sun, 30 Aug 2026 12:08:00 +0000
Message-ID: <557994.patch.067e9aac7d4d@nixpkgs.nixlore.dev>
In-Reply-To: <557994@nixpkgs.nixlore.dev>
References: <557994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557994/commits/067e9aac7d4d2f6ceb19ab301b6002ca895798c9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/sphinxcontrib-seqdiag/default.nix       | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix b/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix
index 779a51cccabc..66b67a04d9c5 100644
--- a/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-seqdiag/default.nix
@@ -3,6 +3,7 @@
   blockdiag,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   seqdiag,
   sphinx,
 }:
@@ -10,14 +11,16 @@
 buildPythonPackage rec {
   pname = "sphinxcontrib-seqdiag";
   version = "3.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-QH5IeXZz9x2Ujp/6BHFsrB2ZqeyPYW3jdk1C0DNBZXQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     blockdiag
     seqdiag
     sphinx
