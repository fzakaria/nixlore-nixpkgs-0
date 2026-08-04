From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.strategies: migrate to pyproject
Date: Tue, 04 Aug 2026 21:10:15 +0000
Message-ID: <549295.patch.6bf38b510339@nixpkgs.nixlore.dev>
In-Reply-To: <549295@nixpkgs.nixlore.dev>
References: <549295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549295/commits/6bf38b510339d3105cb6a18dee688f374b75950b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strategies/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strategies/default.nix b/pkgs/development/python-modules/strategies/default.nix
index 07aa6b8f00db..309ba59608ac 100644
--- a/pkgs/development/python-modules/strategies/default.nix
+++ b/pkgs/development/python-modules/strategies/default.nix
@@ -4,20 +4,24 @@
   fetchPypi,
   multipledispatch,
   toolz,
+  setuptools,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "strategies";
   version = "0.2.3";
-  format = "setuptools";
+
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "02i4ydrs9k61p8iv2vl2akks8p9gc88rw8031wlwb1zqsyjmb328";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     multipledispatch
     toolz
   ];
