From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] zls: fix build by moving dep linking to postConfigure
Date: Sun, 08 Feb 2026 21:46:52 +0000
Message-ID: <488500.patch.b1a6d54b94e0@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/b1a6d54b94e0e61967719a331706169768603ea2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit e20232eab690 moved ZIG_GLOBAL_CACHE_DIR setup from an
addEnvHooks call (which ran before all phases) into zigConfigurePhase.
This broke zls because $ZIG_GLOBAL_CACHE_DIR was unset during
postPatch, causing `ln -s ... /p` (Permission denied).

Move the symlink creation to postConfigure where the variable is now
available.
---
 pkgs/development/tools/zls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 849309893cdf..9e6e2b4eb207 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -40,7 +40,7 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
 
     nativeBuildInputs = [ zig_0_14 ];
 
-    postPatch = ''
+    postConfigure = ''
       ln -s ${callPackage ./deps_0_14.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
     '';
   };
@@ -58,7 +58,7 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
 
     nativeBuildInputs = [ zig_0_15 ];
 
-    postPatch = ''
+    postConfigure = ''
       ln -s ${callPackage ./deps_0_15.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
     '';
   };
