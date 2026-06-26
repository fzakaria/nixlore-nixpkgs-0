From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strct: support setuptools 82
Date: Fri, 26 Jun 2026 07:16:30 +0000
Message-ID: <535523.patch.fd5878533a8d@nixpkgs.nixlore.dev>
In-Reply-To: <535523@nixpkgs.nixlore.dev>
References: <535523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535523/commits/fd5878533a8db6bd401be1863a39c813f3d0b366
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strct/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/strct/default.nix b/pkgs/development/python-modules/strct/default.nix
index ff38db934034..cbc80a0261bd 100644
--- a/pkgs/development/python-modules/strct/default.nix
+++ b/pkgs/development/python-modules/strct/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
   setuptools,
   pytestCheckHook,
@@ -20,6 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-4IykGzy1PTrRAbx/sdtzL4My4cDSlplL9rOFBcLbaB8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "support-setuptools-82.patch";
+      url = "https://github.com/shaypal5/strct/commit/5005a939b590cd992d985128a2c1dba230a7fe41.patch";
+      includes = [ "setup.py" ];
+      hash = "sha256-0vRRst79G6JZZ+IzBR7rr85nOo0qY0ikVBz4Lvauwbc=";
+    })
+  ];
+
   # don't append .dev0 to version
   env.RELEASING_PROCESS = "1";
 
