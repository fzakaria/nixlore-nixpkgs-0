From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.outlines: add missing `pillow` dependency
Date: Wed, 22 Jul 2026 21:31:11 +0000
Message-ID: <544694.patch.38bf1d29cdb6@nixpkgs.nixlore.dev>
In-Reply-To: <544694@nixpkgs.nixlore.dev>
References: <544694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544694/commits/38bf1d29cdb67481883a6be7975747164b29154b
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was always missing but had previously been masked by torch covering the
library unconditionally until #536976.

Notably this broke the CUDA build of vllm.
---
 pkgs/development/python-modules/outlines/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
index 475913ba11da..f8b7fbfa7851 100644
--- a/pkgs/development/python-modules/outlines/default.nix
+++ b/pkgs/development/python-modules/outlines/default.nix
@@ -20,6 +20,7 @@
   nest-asyncio,
   numpy,
   outlines-core,
+  pillow,
   pycountry,
   pydantic,
   torch,
@@ -89,6 +90,7 @@ buildPythonPackage (finalAttrs: {
     nest-asyncio
     numpy
     outlines-core
+    pillow
     pycountry
     pydantic
     torch
