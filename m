From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mycli: fix build
Date: Wed, 11 Mar 2026 07:45:37 +0000
Message-ID: <498758.patch.a4830c9b46be@nixpkgs.nixlore.dev>
In-Reply-To: <498758@nixpkgs.nixlore.dev>
References: <498758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498758/commits/a4830c9b46be8579eafcc3f1a554364e2875885c
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mycli is particular about using sqlglot 27, and we recently [upgraded to
sqlglot 28](https://github.com/nixos/nixpkgs/commit/8c4b7cc680af32950d67404c975601c846a5571a).
---
 pkgs/by-name/my/mycli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index f6693a8d892b..c2719a2a2c59 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -18,6 +18,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "sqlglot" # https://github.com/dbcli/mycli/issues/1696
     "sqlparse"
     "click"
   ];
