From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.einops: remove unused test dependencies
Date: Wed, 07 Oct 2026 16:37:58 +0000
Message-ID: <571407.patch.40529d79a5cc@nixpkgs.nixlore.dev>
In-Reply-To: <571407@nixpkgs.nixlore.dev>
References: <571407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571407/commits/40529d79a5cce3a097451a9f3e3b441adc4df846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not executing juypter notebook playbooks (see comment at disabledTestPaths), so we don't need those
---
 pkgs/development/python-modules/einops/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index d240ce0c43d9..ffeefb46a57e 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -7,13 +7,8 @@
   hatchling,
 
   # tests
-  jupyter,
-  nbconvert,
   numpy,
-  parameterized,
-  pillow,
   pytestCheckHook,
-  torch,
   writableTmpDirAsHomeHook,
 }:
 
@@ -33,13 +28,8 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
 
   nativeCheckInputs = [
-    jupyter
-    nbconvert
     numpy
-    parameterized
-    pillow
     pytestCheckHook
-    torch
     writableTmpDirAsHomeHook
   ];
 
