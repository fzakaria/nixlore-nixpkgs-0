From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] nixos-secrets: rename the `!local` flag back to `deploy`
Date: Wed, 29 Jul 2026 18:52:47 +0000
Message-ID: <547171.patch.673289b13088@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/673289b1308898abd83f12520b5f24266b72a7c4
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/secrets.nix                  |  6 +++---
 pkgs/by-name/ni/nixos-secrets/README.md             |  2 +-
 .../nixos-secrets/example/basic-config/default.nix  |  6 ++++--
 .../nixos-secrets/example/common/backend-plain.nix  |  1 -
 .../nixos-secrets/example/common/backend-prompt.nix |  1 -
 .../example/structured-ids/default.nix              | 13 +++++++++----
 .../ni/nixos-secrets/src/nixos_secrets/config.py    | 10 +++++-----
 .../ni/nixos-secrets/src/nixos_secrets/deploy.py    |  2 +-
 .../nixos-secrets/src/nixos_secrets/nix/jsonify.nix |  2 +-
 9 files changed, 24 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/security/secrets.nix b/nixos/modules/security/secrets.nix
index 71f67f5d4a68..f99471a94e16 100644
--- a/nixos/modules/security/secrets.nix
+++ b/nixos/modules/security/secrets.nix
@@ -145,13 +145,13 @@ let
           type = path;
         };
 
-        local = lib.mkOption {
+        deploy = lib.mkOption {
           description = ''
-            Files with this flag will not be included in the file list passed to
+            Files with this flag will be included in the file list passed to
             the `deploy` script.
           '';
           type = bool;
-          default = false;
+          default = true;
         };
       };
     };
diff --git a/pkgs/by-name/ni/nixos-secrets/README.md b/pkgs/by-name/ni/nixos-secrets/README.md
index 2c553f1c3028..336087c22e6e 100644
--- a/pkgs/by-name/ni/nixos-secrets/README.md
+++ b/pkgs/by-name/ni/nixos-secrets/README.md
@@ -224,7 +224,7 @@ Backends might need to perform maintenance work on the secret files on disk. Thi
 
 ### Deployment
 
-Backends can also provide `deploy.local` and `deploy.remote` scripts. Note that each secret file has a `local` flag that is off by default. Users can choose to disable deployment for any of their secrets by setting said flag to `true`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
+Backends can also provide `deploy.local` and `deploy.remote` scripts. Note that each secret file has a `deploy` flag that is on by default. Users can choose to disable deployment for any of their secrets by setting said flag to `false`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
 
 The names of the two scripts might give away their intended purpose. The former is meant for deploying the secrets to a system that has its system root mounted to the current machine's filesystem and will therefore receive a path to the system root as its first argument. The latter is meant for deploying to fully remote systems.
 
diff --git a/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix b/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix
index 23ced641c493..5106a548c27d 100644
--- a/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix
+++ b/pkgs/by-name/ni/nixos-secrets/example/basic-config/default.nix
@@ -8,6 +8,9 @@
   ];
 
   secrets = {
+    defaultGeneratorBackend = "plain";
+    defaultPromptBackend = "simple";
+
     age.publicKeys = [
       "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
       "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
@@ -27,7 +30,7 @@
 
     generators.example = {
       prompts = [ "example" ];
-      files.example.local = true;
+      files.example.deploy = false;
       script =
         pkgs:
         pkgs.writeScript "gen-example" ''
@@ -57,7 +60,6 @@
 
     generators.derivedPlain = {
       dependencies = [ "derived" ];
-      files.derived.local = true;
       script =
         pkgs:
         pkgs.writeScript "gen-derived-plain" ''
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix
index 40dd4d81817d..5e335ad3ceb5 100644
--- a/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-plain.nix
@@ -33,7 +33,6 @@ in
   };
 
   config.secrets = {
-    defaultGeneratorBackend = "plain";
     generatorBackends.plain = {
       get = mkScript "get" ''
         out=''${out:?} # Make shellcheck happy
diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix
index 1f41abac112c..0b8183d653ac 100644
--- a/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-prompt.nix
@@ -10,7 +10,6 @@ let
 in
 {
   secrets = {
-    defaultPromptBackend = "simple";
     promptBackends.simple.script = mkScript "prompt" ''
       out=''${out:?} # Make shellcheck happy
 
diff --git a/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix
index f387d14fc26c..6752cbe63f04 100644
--- a/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix
+++ b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix
@@ -17,6 +17,9 @@ in
   ];
 
   secrets = {
+    defaultGeneratorBackend = "plain";
+    defaultPromptBackend = "simple";
+
     age.publicKeys = [
       "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
       "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
@@ -41,7 +44,8 @@ in
       };
 
       prompts = [ "example" ];
-      files.example = { };
+      files.example.deploy = false;
+
       script =
         pkgs:
         pkgs.writeScript "gen-example" ''
@@ -59,15 +63,16 @@ in
         };
       in
       {
+        backend = "age";
+
         id = {
           group = "first";
           name = "derived";
         };
 
-        backend = "age";
         dependencies = [ dep ];
-
         files.derived = { };
+
         script =
           pkgs:
           pkgs.writeScript "gen-derived" ''
@@ -96,8 +101,8 @@ in
         };
 
         dependencies = [ dep ];
-
         files.derived = { };
+
         script =
           pkgs:
           pkgs.writeScript "gen-derived-plain" ''
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
index 553348bf51e1..a9ee627b869e 100644
--- a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
@@ -64,7 +64,7 @@ class SecretsGeneratorBackend:
 @dataclass
 class SecretsFile:
     name: str
-    local: bool
+    deploy: bool
 
     def from_jsom(name: str, json: Any) -> Self:
         if safe_name_regex.search(name) is None:
@@ -72,7 +72,7 @@ class SecretsFile:
                 f"File '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
             )
 
-        return SecretsFile(name=name, local=json["local"])
+        return SecretsFile(name=name, deploy=json["deploy"])
 
 
 @dataclass
@@ -174,7 +174,7 @@ class SecretsConfig:
     def files_for_backend(
         self: Self,
         backend: SecretsGeneratorBackend,
-        no_local: bool = False,
+        deployed_only: bool = False,
     ) -> List[tuple[str, str]]:
         files = []
         for generator in self.generators.values():
@@ -182,8 +182,8 @@ class SecretsConfig:
                 continue
 
             for file in generator.files.values():
-                # Checks that no_local implies !file.local
-                if not no_local or no_local and not file.local:
+                # Checks that deployed_only implies file.deploy
+                if not deployed_only or deployed_only and file.deploy:
                     files.append((generator.name, file.name))
 
         return files
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py
index 630ce0d7b778..f4d9c33604d1 100644
--- a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/deploy.py
@@ -10,7 +10,7 @@ def deploy(args: SecretsArgs, config: SecretsConfig):
     print(f"Running deploy scripts for {len(config.generatorBackends)} backends:")
 
     for backend in config.generatorBackends.values():
-        files = config.files_for_backend(backend, no_local=True)
+        files = config.files_for_backend(backend, deployed_only=True)
 
         if not files:
             print(f"- Skipping '{backend.name}' (no files to deploy)")
diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
index 8004918441c7..21a0a5907d44 100644
--- a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
@@ -147,7 +147,7 @@ else
         files = lib.mapAttrs' (_: file: {
           inherit (file) name;
           value = {
-            inherit (file) local;
+            inherit (file) deploy;
           };
         }) generator.files;
       };
