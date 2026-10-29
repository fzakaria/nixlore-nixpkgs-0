From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] mercurial: use pyproject.toml
Date: Thu, 29 Oct 2026 13:34:55 +0000
Message-ID: <580509.patch.ce89b3ab4205@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509/commits/ce89b3ab4205ae47ae7f1159bffe80b199a225e3
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 9b57fc411e86..0732bfca706c 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -37,7 +37,6 @@ let
     pygments
     setuptools
     setuptools-scm
-    pip
     ;
 
 in
@@ -50,7 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-hYOeDznmy4k6iJMqo272YXWfPFxd5FUa0mvZ31PLcaI=";
   };
 
-  pyproject = false;
+  pyproject = true;
 
   cargoDeps =
     if rustSupport then
@@ -78,7 +77,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installShellFiles
     setuptools
     setuptools-scm
-    pip
   ]
   ++ lib.optionals rustSupport [
     rustPlatform.cargoSetupHook
@@ -149,9 +147,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
         inherit (finalAttrs) src version meta;
 
-        buildInputs = finalAttrs.buildInputs ++ finalAttrs.propagatedBuildInputs;
-        nativeBuildInputs = finalAttrs.nativeBuildInputs;
-
         dontUnpack = true;
         dontPatch = true;
         dontConfigure = true;
