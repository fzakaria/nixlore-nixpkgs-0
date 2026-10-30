From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: prefer zstd.out over zstd
Date: Fri, 30 Oct 2026 00:02:59 +0000
Message-ID: <580734.patch.3cddcd08e1a0@nixpkgs.nixlore.dev>
In-Reply-To: <580734@nixpkgs.nixlore.dev>
References: <580734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580734/commits/3cddcd08e1a040b8e5d51c1ae8f2e9c2de0ed71c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zstd also bundles some bash scripts, one of which depends on gnugrep.
NodeJS may simply want just the zstd library, without the additional dependencies,
so this is an attempt to do that
---
 pkgs/development/web/nodejs/nodejs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 0e5b12cede81..56003ac4ed26 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -180,7 +180,7 @@ let
     merve = if majorVersion == "24" then (merve.override { simdutf = null; }) else merve;
   })
   // (lib.optionalAttrs useSharedZstd {
-    inherit zstd;
+    zstd = zstd.out;
   });
 
   sharedLibInputs = [ icu ] ++ builtins.attrValues sharedLibDeps;
