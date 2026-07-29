From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] nixos-vars: clean up example directory a bit further
Date: Wed, 29 Jul 2026 18:52:00 +0000
Message-ID: <547171.patch.bea30617fe02@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/bea30617fe0285c2f1d3d41e970f9425e1304720
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-vars/example/config.json | 31 -------------------
 .../ni/nixos-vars/example/config/default.nix  | 21 ++-----------
 .../by-name/ni/nixos-vars/example/default.nix |  5 ---
 .../ni/nixos-vars/example/flake/flake.nix     |  1 +
 4 files changed, 3 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-vars/example/config.json

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.json b/pkgs/by-name/ni/nixos-vars/example/config.json
deleted file mode 100644
index 4d94b569dbcc..000000000000
--- a/pkgs/by-name/ni/nixos-vars/example/config.json
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-	"_type": "vars-configuration",
-	"generatorBackends": {
-		"example": {
-			"delete": null,
-			"deploy": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv",
-			"deployLocal": null,
-			"exists": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv",
-			"get": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv",
-			"list": null,
-			"set": "/nix/store/58h5921qd8w396g8zq8jpimm9l144qq0-noop.drv"
-		}
-	},
-	"generators": {
-		"example": {
-			"backend": "example",
-			"dependencies": [],
-			"files": {
-				"example": {
-					"deploy": true,
-					"name": "example",
-					"secret": true
-				}
-			},
-			"prompts": [],
-			"script": "/nix/store/lp9nw1kw5nqkmc8nlvf1fx0hin3f48kb-gen-example.drv"
-		}
-	},
-	"promptBackends": {},
-	"prompts": {}
-}
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index b978ee22376f..cd2d00fe4aa6 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -35,23 +35,6 @@
     };
 
     generators.derived = {
-      dependencies = [ "example" ];
-      files.derived.deploy = false;
-      script =
-        pkgs:
-        pkgs.writeScript "gen-derived" ''
-          #!/bin/sh
-          export PATH="${
-            lib.makeBinPath [
-              pkgs.coreutils
-              pkgs.cowsay
-            ]
-          }"
-          cat $in/example/example | cowsay > $out/derived
-        '';
-    };
-
-    generators.derived2 = {
       backend = "age";
       dependencies = [ "example" ];
       files.derived.deploy = true;
@@ -69,8 +52,8 @@
         '';
     };
 
-    generators.derived3 = {
-      dependencies = [ "derived2" ];
+    generators.derivedPlain = {
+      dependencies = [ "derived" ];
       files.derived.deploy = false;
       script =
         pkgs:
diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
index 68dc425b50c5..aba09c8745dc 100644
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/default.nix
@@ -1,12 +1,7 @@
-# Can be used to inspect the JSON output of the evaluator.
-#
-# Run via:
-# nix-instantiate --eval --json --strict ./example | jq
 let
   pkgs = import ../../../../.. { };
 in
 import ../nix_vars/nix/jsonify.nix {
-  # inherit config;
   config = import ./config;
   pkgsTarget = pkgs;
   pkgsHost = pkgs;
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index a3b8cc6de41b..b9460f874049 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -8,6 +8,7 @@
       modules = [ ../config.nix ];
     };
 
+    # Example of how one can override the host package set!
     varsConfigurations.differentArch = import ../../nix_vars/nix/jsonify.nix {
       config = inputs.self.nixosConfigurations.example;
       pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
