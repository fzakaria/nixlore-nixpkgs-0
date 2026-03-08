From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.httpagentparser: 1.9.5 -> 1.9.9
Date: Sun, 08 Mar 2026 14:39:33 +0000
Message-ID: <497921.patch.92ab9976a2a2@nixpkgs.nixlore.dev>
In-Reply-To: <497921@nixpkgs.nixlore.dev>
References: <497921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497921/commits/92ab9976a2a278302e194047965540db9319fd52
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/httpagentparser/default.nix           | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/httpagentparser/default.nix b/pkgs/development/python-modules/httpagentparser/default.nix
index dcb857e53b8e..ea304e64af17 100644
--- a/pkgs/development/python-modules/httpagentparser/default.nix
+++ b/pkgs/development/python-modules/httpagentparser/default.nix
@@ -2,18 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "httpagentparser";
-  version = "1.9.5";
-  format = "setuptools";
+  version = "1.9.9";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-U879nWWZD2/lnAN4ytjqG53493DS6L2dh2LtrgM76Ao=";
+    hash = "sha256-I7yvCTJbF692NCg8pk2iP0hcXYO5SB/22IQTp8W8bek=";
   };
 
+  build-system = [ setuptools ];
+
   # PyPi version does not include test directory
   doCheck = false;
 
