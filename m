From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.sphinxcontrib-log-cabinet: migrate to pyproject
Date: Sun, 30 Aug 2026 12:07:52 +0000
Message-ID: <557994.patch.e7fe75c99c31@nixpkgs.nixlore.dev>
In-Reply-To: <557994@nixpkgs.nixlore.dev>
References: <557994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557994/commits/e7fe75c99c3135f9362fa192cfbbd4a318e06fb2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/sphinxcontrib-log-cabinet/default.nix   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix b/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
index faa5daccbf22..f713b7d62ded 100644
--- a/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-log-cabinet/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   sphinx,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinxcontrib-log-cabinet";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "davidism";
@@ -17,7 +18,9 @@ buildPythonPackage (finalAttrs: {
     sha256 = "03cxspgqsap9q74sqkdx6r6b4gs4hq6dpvx4j58hm50yfhs06wn1";
   };
 
-  propagatedBuildInputs = [ sphinx ];
+  build-system = [ setuptools ];
+
+  dependencies = [ sphinx ];
 
   pythonImportsCheck = [ "sphinxcontrib.log_cabinet" ];
 
