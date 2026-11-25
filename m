From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kas: 5.4 -> 5.5
Date: Wed, 25 Nov 2026 20:14:06 +0000
Message-ID: <593260.patch.401423cff949@nixpkgs.nixlore.dev>
In-Reply-To: <593260@nixpkgs.nixlore.dev>
References: <593260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593260/commits/401423cff94919681086c4dbe77786bcf0d08ac3
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/siemens/kas/releases/tag/5.5
---
 pkgs/by-name/ka/kas/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kas/package.nix b/pkgs/by-name/ka/kas/package.nix
index 49fd9e9a81ff..9ce322bd0b9a 100644
--- a/pkgs/by-name/ka/kas/package.nix
+++ b/pkgs/by-name/ka/kas/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "kas";
-  version = "5.4";
+  version = "5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "siemens";
     repo = "kas";
     tag = finalAttrs.version;
-    hash = "sha256-wETe3VgG5ZEQjWXgcC/u42ZzzPIMqrBEcZmaDcK5yRY=";
+    hash = "sha256-4yaOCu42pDoqAnx1TSAMPf5c/zaHTHuul2GMcC+WvVY=";
   };
 
   patches = [ ./pass-terminfo-env.patch ];
@@ -27,6 +27,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   dependencies = with python3.pkgs; [
     setuptools # pkg_resources is imported during runtime
     kconfiglib
+    colorlog
     jsonschema
     distro
     pyyaml
