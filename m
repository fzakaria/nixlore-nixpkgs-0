From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] srcOnly: move dontUnpack warning into dontUnpack binding
Date: Wed, 16 Jul 2025 22:05:46 +0000
Message-ID: <425937.patch.8dfbfd4d8c98@nixpkgs.nixlore.dev>
In-Reply-To: <425937@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937/commits/8dfbfd4d8c9895c97e4c5af89d7478db4ee98d74
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a refactor to benefit later changes that shouldn't cause any
rebuilds. Unfortunately, the new code doesn't look great with nixfmt.
---
 pkgs/build-support/src-only/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index b077d88b0328..c0058b2e9ea4 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -50,7 +50,8 @@ let
     ];
     separateDebugInfo = false;
 
-    dontUnpack = false;
+    dontUnpack = lib.warnIf (args.dontUnpack or false
+    ) "srcOnly: derivation has dontUnpack set, overriding" false;
 
     dontInstall = false;
     installPhase = "cp -pr --reflink=auto -- . $out";
@@ -59,4 +60,4 @@ let
   stdenv = args.stdenv or (lib.warn "srcOnly: stdenv not provided, using stdenvNoCC" stdenvNoCC);
   drv = stdenv.mkDerivation (args // argsToOverride);
 in
-lib.warnIf (args.dontUnpack or false) "srcOnly: derivation has dontUnpack set, overriding" drv
+drv
