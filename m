From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nixos-vars: rename `deploy` -> `local` and remove the unused `secret` flag
Date: Wed, 29 Jul 2026 18:52:31 +0000
Message-ID: <547171.patch.8f0061952a87@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/8f0061952a8764f9e18b4a8ead80399e37efdf83
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some code review comments
---
 nixos/modules/security/vars.nix               | 23 ++++---------------
 pkgs/by-name/ni/nixos-vars/README.md          |  2 +-
 .../ni/nixos-vars/example/config/default.nix  |  6 ++---
 .../ni/nixos-vars/example/flake/flake.lock    | 12 +++++-----
 .../ni/nixos-vars/example/flake/flake.nix     |  2 +-
 .../ni/nixos-vars/src/nixos_vars/config.py    |  9 ++++----
 .../ni/nixos-vars/src/nixos_vars/deploy.py    |  2 +-
 .../nixos-vars/src/nixos_vars/nix/jsonify.nix |  2 +-
 8 files changed, 22 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index f8702e3a3fe1..98733dee392f 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -125,28 +125,13 @@ let
           type = lib.types.path;
         };
 
-        deploy = lib.mkOption {
+        local = lib.mkOption {
           description = ''
-            Whether the file should be deployed to the target machine. Disable
-            this if the generated file is only used as an input to other
-            generators.
-
-            This option is not currently used by the CLI.
-          '';
-          type = lib.types.bool;
-          default = true;
-        };
-
-        secret = lib.mkOption {
-          description = ''
-            Whether the file should be treated as a secret. Backends might
-            treat such files differently (e.g. they might choose not to encrypt
-            them).
-
-            This option is not currently used by the CLI.
+            Files with this flag will not be included in the file list passed to
+            the `deploy` script.
           '';
           type = lib.types.bool;
-          default = true;
+          default = false;
         };
       };
     };
diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index ae66030860cd..67645310338e 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -224,7 +224,7 @@ Backends might need to perform maintenance work on the secret files on disk. Thi
 
 ### Deployment
 
-Backends can also provide `deployLocal` and `deploy` scripts. Note that each secret file has a `deploy` flag that is on by default. Users can choose to disable deployment for any of their secrets. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above (as long as it is never used together with a file that has its `deploy` flag set to `true`).
+Backends can also provide `deployLocal` and `deploy` scripts. Note that each secret file has a `local` flag that is off by default. Users can choose to disable deployment for any of their secrets by setting said flag to `true`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
 
 The names of the two scripts might give away their intended purpose. The former is meant for deploying the secrets to a system that has its system root mounted to the current machine's filesystem and will therefore receive a path to the system root as its first argument. The latter is meant for deploying to fully remote systems.
 
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index babfda8ec222..bc29a05eac2c 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -25,7 +25,7 @@
 
     generators.example = {
       prompts = [ "example" ];
-      files.example.deploy = false;
+      files.example.local = true;
       script =
         pkgs:
         pkgs.writeScript "gen-example" ''
@@ -38,7 +38,7 @@
     generators.derived = {
       backend = "age";
       dependencies = [ "example" ];
-      files.derived.deploy = true;
+      files.derived.local = false;
       script =
         pkgs:
         pkgs.writeScript "gen-derived" ''
@@ -55,7 +55,7 @@
 
     generators.derivedPlain = {
       dependencies = [ "derived" ];
-      files.derived.deploy = false;
+      files.derived.local = true;
       script =
         pkgs:
         pkgs.writeScript "gen-derived" ''
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock b/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
index d4b79319f784..bd5197e9fbbc 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
@@ -2,16 +2,16 @@
   "nodes": {
     "nixpkgs": {
       "locked": {
-        "lastModified": 1781577229,
-        "narHash": "sha256-lrp67w8AulE9Ks53n27I45ADSzbOCn4H+CNW1Ck8B+8=",
-        "owner": "nixos",
+        "lastModified": 1786393488,
+        "narHash": "sha256-WFP4dchjwBn9Gf806sxrVA1OWsbGqpP/uwUHYPvX+aw=",
+        "owner": "starlitcanopy",
         "repo": "nixpkgs",
-        "rev": "567a49d1913ce81ac6e9582e3553dd90a955875f",
+        "rev": "fa1db85d35c981df697a23dc27d226b63b63a75e",
         "type": "github"
       },
       "original": {
-        "owner": "nixos",
-        "ref": "nixos-unstable",
+        "owner": "starlitcanopy",
+        "ref": "master",
         "repo": "nixpkgs",
         "type": "github"
       }
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index 0ba23347430e..fbbdd29f6a07 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -1,5 +1,5 @@
 {
-  inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
+  inputs.nixpkgs.url = "github:starlitcanopy/nixpkgs?ref=master";
 
   outputs = inputs: {
     nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
index ae58ae9f1565..510abd428b23 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
@@ -59,8 +59,7 @@ class VarsGeneratorBackend:
 @dataclass
 class VarsFile:
     name: str
-    deploy: bool
-    secret: bool
+    local: bool
 
     def from_jsom(name: str, json: Any) -> Self:
         return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
@@ -158,7 +157,9 @@ class VarsConfig:
         return result
 
     def files_for_backend(
-        self: Self, backend: VarsGeneratorBackend
+        self: Self,
+        backend: VarsGeneratorBackend,
+        no_local: bool = False,
     ) -> List[tuple[str, str]]:
         files = []
         for generator in self.generators.values():
@@ -166,7 +167,7 @@ class VarsConfig:
                 continue
 
             for file in generator.files.values():
-                if file.deploy:
+                if no_local and file.local:
                     files.append((generator.name, file.name))
 
         return files
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
index b66e15ed4763..ffabf2a6858a 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/deploy.py
@@ -10,7 +10,7 @@ def deploy(args: VarsArgs, config: VarsConfig):
     print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
 
     for backend in config.generatorBackends.values():
-        files = config.files_for_backend(backend)
+        files = config.files_for_backend(backend, no_local=True)
 
         if not files:
             print(f"- Skipping '{backend.name}' (no files to deploy)")
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
index ca3a3d3fbcbf..7ee39373a6bd 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
@@ -89,7 +89,7 @@ else
       inherit (generator) prompts dependencies backend;
       script = evalDeferredPackage generator.script;
       files = lib.mapAttrs (_: file: {
-        inherit (file) name deploy secret;
+        inherit (file) name local;
       }) generator.files;
     }) cfg.generators;
   }
