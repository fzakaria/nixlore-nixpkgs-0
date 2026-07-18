From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yokadi: migrate to pyproject
Date: Sat, 18 Jul 2026 21:44:58 +0000
Message-ID: <543330.patch.593f8e0bde12@nixpkgs.nixlore.dev>
In-Reply-To: <543330@nixpkgs.nixlore.dev>
References: <543330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543330/commits/593f8e0bde12c3d822f95d9682e26d9254566a7e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yokadi/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yokadi/package.nix b/pkgs/by-name/yo/yokadi/package.nix
index 506143bce85d..8d427f3253b0 100644
--- a/pkgs/by-name/yo/yokadi/package.nix
+++ b/pkgs/by-name/yo/yokadi/package.nix
@@ -7,13 +7,15 @@
 python3Packages.buildPythonApplication rec {
   pname = "yokadi";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchurl {
     url = "https://yokadi.github.io/download/${pname}-${version}.tar.gz";
     hash = "sha256-zF2ffHeU+i7wzu1u4DhQ5zJXr8AjXboiyFAisXNX6TM=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
   dependencies = with python3Packages; [
     python-dateutil
     sqlalchemy
@@ -22,6 +24,10 @@ python3Packages.buildPythonApplication rec {
     colorama
   ];
 
+  pythonRelaxDeps = [
+    "python-dateutil"
+  ];
+
   # Yokadi doesn't have any tests
   doCheck = false;
 
