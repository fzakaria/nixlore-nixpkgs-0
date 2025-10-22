From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python3.pkgs.pymorphy3-dicts-ru: use pyproject attribute
Date: Wed, 22 Oct 2025 08:57:00 +0000
Message-ID: <454488.patch.bcf30ec0bde4@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/bcf30ec0bde4469b74e517e89b80fe5d6942e91b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy3-dicts-ru/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
index 39a85139f39e..c30e31b6efb8 100644
--- a/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
+++ b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
@@ -2,6 +2,9 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+
+  # build-system
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -14,6 +17,10 @@ buildPythonPackage rec {
     hash = "sha256-Oas3nUypBbr+1Q9a/Do95vlkNgV3b7yrxNMIjU7TgrA=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # has no tests
   doCheck = false;
 
