From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dirty-equals: enable structuredAttrs, use finalAttrs
Date: Fri, 24 Jul 2026 23:11:20 +0000
Message-ID: <545428.patch.ed5ca467b977@nixpkgs.nixlore.dev>
In-Reply-To: <545428@nixpkgs.nixlore.dev>
References: <545428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545428/commits/ed5ca467b977ecd1133d3beae6699345fba82d5e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dirty-equals/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dirty-equals/default.nix b/pkgs/development/python-modules/dirty-equals/default.nix
index ff085567ec7c..c1d5812ac9c2 100644
--- a/pkgs/development/python-modules/dirty-equals/default.nix
+++ b/pkgs/development/python-modules/dirty-equals/default.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  dirty-equals = buildPythonPackage rec {
+  dirty-equals = buildPythonPackage (finalAttrs: {
     pname = "dirty-equals";
     version = "0.11.0";
     pyproject = true;
@@ -18,7 +18,7 @@ let
     src = fetchFromGitHub {
       owner = "samuelcolvin";
       repo = "dirty-equals";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-JFKWrbMdxhvSBbjQ+S9HPW87CK+5ZZiXHg8Wltlv2YY=";
     };
 
@@ -44,13 +44,15 @@ let
 
     pythonImportsCheck = [ "dirty_equals" ];
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Module for doing dirty (but extremely useful) things with equals";
       homepage = "https://github.com/samuelcolvin/dirty-equals";
-      changelog = "https://github.com/samuelcolvin/dirty-equals/releases/tag/${src.tag}";
+      changelog = "https://github.com/samuelcolvin/dirty-equals/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ fab ];
     };
-  };
+  });
 in
 dirty-equals
