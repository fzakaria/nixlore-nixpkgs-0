From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cytoolz: reduce build time dependencies
Date: Mon, 23 Mar 2026 01:02:39 +0000
Message-ID: <502365.patch.ade8781f1b9f@nixpkgs.nixlore.dev>
In-Reply-To: <502365@nixpkgs.nixlore.dev>
References: <502365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502365/commits/ade8781f1b9f6ec9f1b4cdfba7b08a638a823185
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cytoolz/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cytoolz/default.nix b/pkgs/development/python-modules/cytoolz/default.nix
index 70ea9d121e39..8f6f04b9db22 100644
--- a/pkgs/development/python-modules/cytoolz/default.nix
+++ b/pkgs/development/python-modules/cytoolz/default.nix
@@ -5,7 +5,6 @@
   pytestCheckHook,
   cython,
   setuptools,
-  setuptools-git-versioning,
   toolz,
 }:
 
@@ -27,10 +26,9 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "dynamic = [\"version\"]" "version = \"${finalAttrs.version}\""
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     cython
     setuptools
-    setuptools-git-versioning
   ];
 
   dependencies = [ toolz ];
