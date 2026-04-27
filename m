From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zarr: don't depend on uv
Date: Mon, 27 Apr 2026 14:51:02 +0000
Message-ID: <514059.patch.65704869f94d@nixpkgs.nixlore.dev>
In-Reply-To: <514059@nixpkgs.nixlore.dev>
References: <514059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514059/commits/65704869f94d7817b5f7e2da79e8dcb4d24be192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disable the test that requires uv.
---
 pkgs/development/python-modules/zarr/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index ce134cda79c5..5a39ed30ba26 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -33,7 +33,6 @@
   pytest-asyncio,
   pytestCheckHook,
   tomlkit,
-  uv,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -87,7 +86,6 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytestCheckHook
     tomlkit
-    uv
   ]
   ++ finalAttrs.finalPackage.passthru.optional-dependencies.cli;
 
