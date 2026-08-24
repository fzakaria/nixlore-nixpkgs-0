From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: drop conditionals for versions < 0.12
Date: Mon, 24 Aug 2026 19:29:45 +0000
Message-ID: <556175.patch.1f11f5c8ae12@nixpkgs.nixlore.dev>
In-Reply-To: <556175@nixpkgs.nixlore.dev>
References: <556175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556175/commits/1f11f5c8ae125b92f62e21264be8bf9b6b23985d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we only package 0.13+ in nixpkgs.
---
 pkgs/development/compilers/zig/generic.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 842986195940..1e6a3fc99a9c 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -157,13 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
     zig_default_cpu_flag = "-Dcpu=baseline";
 
-    zig_default_optimize_flag =
-      if lib.versionAtLeast finalAttrs.version "0.12" then
-        "--release=safe"
-      else if lib.versionAtLeast finalAttrs.version "0.11" then
-        "-Doptimize=ReleaseSafe"
-      else
-        "-Drelease-safe=true";
+    zig_default_optimize_flag = "--release=safe";
   };
 
   setupHook = ./setup-hook.sh;
