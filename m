From: "Ben Edwards" <ben@artfuldodge.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/default.nix: Allow specialArgs to be passed
Date: Sun, 14 Sep 2025 11:29:29 +0000
Message-ID: <442886.patch.96acd099e164@nixpkgs.nixlore.dev>
In-Reply-To: <442886@nixpkgs.nixlore.dev>
References: <442886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442886/commits/96acd099e1645908c2dded2a4adc14e065553387
X-GitHub-Login: benjumanji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow plain nixos configrations the same power as flakes, we must
expose specialArgs, otherwise a classic pattern importing all of ones
"inputs" (i.e. npins sources), and then exposing them to the module
system becomes impossible due to the fact that imports must be
statically resolvable so these sources cannot be passed in the existing
entry point using _module.args if the sources themselves have modules to
be imported.
---
 nixos/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/default.nix b/nixos/default.nix
index f338e13fadb0..f87dd9a93365 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -1,12 +1,15 @@
 {
   configuration ? import ./lib/from-env.nix "NIXOS_CONFIG" <nixos-config>,
   system ? builtins.currentSystem,
+  # This should only be used for special arguments that need to be evaluated when resolving module structure (like in imports).
+  # For everything else, there's _module.args.
+  specialArgs ? { },
 }:
 
 let
 
   eval = import ./lib/eval-config.nix {
-    inherit system;
+    inherit system specialArgs;
     modules = [ configuration ];
   };
 
