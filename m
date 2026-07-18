From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yokadi: use finalAttrs
Date: Sat, 18 Jul 2026 21:44:59 +0000
Message-ID: <543330.patch.8e0c38fd0e08@nixpkgs.nixlore.dev>
In-Reply-To: <543330@nixpkgs.nixlore.dev>
References: <543330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543330/commits/8e0c38fd0e08e7d4f5d343151e09b5e3f0c4a5ab
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yokadi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/yokadi/package.nix b/pkgs/by-name/yo/yokadi/package.nix
index 8d427f3253b0..78dcab8ad32f 100644
--- a/pkgs/by-name/yo/yokadi/package.nix
+++ b/pkgs/by-name/yo/yokadi/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "yokadi";
   version = "1.3.0";
   pyproject = true;
 
   src = fetchurl {
-    url = "https://yokadi.github.io/download/${pname}-${version}.tar.gz";
+    url = "https://yokadi.github.io/download/yokadi-${finalAttrs.version}.tar.gz";
     hash = "sha256-zF2ffHeU+i7wzu1u4DhQ5zJXr8AjXboiyFAisXNX6TM=";
   };
 
@@ -38,4 +38,4 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.nkpvk ];
   };
-}
+})
