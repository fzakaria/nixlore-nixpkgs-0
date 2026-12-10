From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shogun: don't link with ld.gold
Date: Thu, 10 Dec 2026 09:14:39 +0000
Message-ID: <600244.patch.745ba61aa206@nixpkgs.nixlore.dev>
In-Reply-To: <600244@nixpkgs.nixlore.dev>
References: <600244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600244/commits/745ba61aa206a91c2aee87f3662683b7e465ec30
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ENABLE_LDGOLD defaults to ON: GNU gold is deprecated, so stop linking
with it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sh/shogun/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shogun/package.nix b/pkgs/by-name/sh/shogun/package.nix
index e7ad0d79e559..655cb886316a 100644
--- a/pkgs/by-name/sh/shogun/package.nix
+++ b/pkgs/by-name/sh/shogun/package.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "INTERFACE_PYTHON" pythonSupport)
       (lib.cmakeBool "OpenCV" opencvSupport)
       (lib.cmakeBool "USE_SVMLIGHT" withSvmLight)
+      (lib.cmakeBool "ENABLE_LDGOLD" false)
     ];
 
   env.CXXFLAGS = "-faligned-new";
