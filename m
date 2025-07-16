From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] fixDarwinDylibNames: use stdenv.cc to find targetPrefix
Date: Wed, 16 Jul 2025 20:24:56 +0000
Message-ID: <425903.patch.7706280c8a86@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/7706280c8a8659d920679b60e53873839e654319
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the other derivations use this to find the targetPrefix, and it resolves an eval error.
---
 pkgs/by-name/fi/fixDarwinDylibNames/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fixDarwinDylibNames/package.nix b/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
index 62956b1d2c55..ea5922b27240 100644
--- a/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
+++ b/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  darwin,
+  stdenv,
   makeSetupHook,
 }:
 
 makeSetupHook {
   name = "fix-darwin-dylib-names-hook";
   substitutions = {
-    inherit (darwin.binutils) targetPrefix;
+    inherit (stdenv.cc) targetPrefix;
   };
   meta.platforms = lib.platforms.darwin;
 } ./hook.sh
