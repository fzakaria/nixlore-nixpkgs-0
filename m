From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pyca: support overriding frontend
Date: Fri, 17 Jul 2026 23:39:11 +0000
Message-ID: <543086.patch.a7da6749020e@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086/commits/a7da6749020ee49592226297ef6851355427793c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyca/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
index 3b618cf628eb..437acad0e965 100644
--- a/pkgs/by-name/py/pyca/package.nix
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -51,7 +51,7 @@ let
   };
 
 in
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pyca";
   version = "4.5";
   pyproject = true;
@@ -59,7 +59,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "opencast";
     repo = "pyCA";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-cTkWkOmgxJZlddqaSYKva2wih4Mvsdrd7LD4NggxKQk=";
   };
 
@@ -80,7 +80,7 @@ python3.pkgs.buildPythonApplication rec {
     substituteInPlace pyca/ui/__init__.py \
       --replace-fail \
         'static_folder=' \
-        'static_folder="${frontend}/static") #'
+        'static_folder="${finalAttrs.passthru.frontend}/static") #'
   '';
 
   pythonImportsCheck = [ "pyca" ];
@@ -106,4 +106,4 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [ pmiddend ];
   };
-}
+})
