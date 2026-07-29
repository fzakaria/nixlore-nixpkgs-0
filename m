From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nixos-vars: `deploy` -> `deploy.remote`, `deployLocal` -> `deploy.local`
Date: Wed, 29 Jul 2026 18:52:32 +0000
Message-ID: <547171.patch.89f634f8c7db@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/89f634f8c7db254efc2f3fdefb95489f64287c7b
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix                           | 4 ++--
 .../tests/nixos-vars/basic-generators/config/backend.nix  | 4 ++--
 pkgs/by-name/ni/nixos-vars/README.md                      | 2 +-
 pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix | 6 +++---
 .../ni/nixos-vars/example/config/backend-plain.nix        | 2 +-
 pkgs/by-name/ni/nixos-vars/example/config/default.nix     | 2 +-
 pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py       | 8 ++++----
 pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py         | 1 +
 pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py         | 8 +++-----
 pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix | 4 ++--
 10 files changed, 20 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 98733dee392f..dd8bb8f63278 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -75,14 +75,14 @@ let
           but must be idempotent.
         '';
 
-        deploy = nullableDelayedPackage ''
+        deploy.remote = nullableDelayedPackage ''
           Deploys every available file to the given machine. The list of files
           to deploy is provided as $1 in the same format used by `list`. Any
           additional information required by the deploy script can be provided
           by the user through environment variables.
         '';
 
-        deployLocal = nullableDelayedPackage ''
+        deploy.local = nullableDelayedPackage ''
           Deploys every available file to the machine with system root mounted
           at $1=system_root. The list of files to deploy is provided as $2 in
           the same format used by `list`. This is useful for fresh installs
diff --git a/nixos/tests/nixos-vars/basic-generators/config/backend.nix b/nixos/tests/nixos-vars/basic-generators/config/backend.nix
index 668a30824a64..443055e6bb98 100644
--- a/nixos/tests/nixos-vars/basic-generators/config/backend.nix
+++ b/nixos/tests/nixos-vars/basic-generators/config/backend.nix
@@ -56,12 +56,12 @@ in
 
       fixup = noop;
 
-      deploy = mkBackendScript "deploy" ''
+      deploy.remote = mkBackendScript "deploy-remote" ''
         echo "Not implemented :(" 1>&2
         exit 1
       '';
 
-      deployLocal = mkBackendScript "deployLocal" ''
+      deploy.local = mkBackendScript "deploy-local" ''
         if [[ ! -d "$1" ]]; then
           echo "System root not found" 1>&2
           exit 1
diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index 67645310338e..3865d6e415af 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -224,7 +224,7 @@ Backends might need to perform maintenance work on the secret files on disk. Thi
 
 ### Deployment
 
-Backends can also provide `deployLocal` and `deploy` scripts. Note that each secret file has a `local` flag that is off by default. Users can choose to disable deployment for any of their secrets by setting said flag to `true`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
+Backends can also provide `deploy.local` and `deploy.remote` scripts. Note that each secret file has a `local` flag that is off by default. Users can choose to disable deployment for any of their secrets by setting said flag to `true`. This might be useful (for example) when handling generators that are meant to be used as inputs to other generators, but must not have their outputs deployed right away. A backend can choose to not provide either of the scripts above.
 
 The names of the two scripts might give away their intended purpose. The former is meant for deploying the secrets to a system that has its system root mounted to the current machine's filesystem and will therefore receive a path to the system root as its first argument. The latter is meant for deploying to fully remote systems.
 
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index 91f72a665584..7276cf37a44c 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -173,10 +173,10 @@ in
     list = pkgs: ageScript pkgs "list";
     delete = pkgs: ageScript pkgs "delete";
     fixup = pkgs: ageScript pkgs "fixup";
-    deployLocal = pkgs: ageScript pkgs "deploy-local";
-    deploy = lib.mkIf (cfg.ssh.target != null) (
+    deploy.local = pkgs: ageScript pkgs "deploy-local";
+    deploy.remote = lib.mkIf (cfg.ssh.target != null) (
       pkgs:
-      pkgs.writeScript "deploy" ''
+      pkgs.writeScript "deploy-remote" ''
         #!/bin/sh
         set -euo pipefail
         ${ageScript pkgs "deploy"} | ssh "${cfg.ssh.target}" -i "${cfg.ssh.identity}" '
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
index ae902eaae398..aad90ee5564d 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
@@ -66,7 +66,7 @@ in
                       print(f"{generator.name} {file.name}")
         '';
 
-      deployLocal = mkScript "deployLocal" ''
+      deploy.local = mkScript "deploy-local" ''
         # NOTE: this script will not parse the input file list (my bash-fu is
         # not strong enough...). It will instead push all the secrets to the
         # target machine :p
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index bc29a05eac2c..20baa103a55e 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -58,7 +58,7 @@
       files.derived.local = true;
       script =
         pkgs:
-        pkgs.writeScript "gen-derived" ''
+        pkgs.writeScript "gen-derived-plain" ''
           #!/bin/sh
           export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
           cat $in/derived/derived > $out/derived
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
index 510abd428b23..f1466ec3b53d 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
@@ -39,7 +39,7 @@ class VarsGeneratorBackend:
     delete: Optional[str]
     list: Optional[str]
     fixup: Optional[str]
-    deploy: Optional[str]
+    deployRemote: Optional[str]
     deployLocal: Optional[str]
 
     def from_jsom(name: str, json: Any) -> Self:
@@ -51,8 +51,8 @@ class VarsGeneratorBackend:
             delete=json.get("delete"),
             list=json.get("list"),
             fixup=json.get("fixup"),
-            deploy=json["deploy"],
-            deployLocal=json.get("deployLocal"),
+            deployRemote=json["deploy"].get("remote"),
+            deployLocal=json["deploy"].get("local"),
         )
 
 
@@ -62,7 +62,7 @@ class VarsFile:
     local: bool
 
     def from_jsom(name: str, json: Any) -> Self:
-        return VarsFile(name=name, deploy=json["deploy"], secret=json["secret"])
+        return VarsFile(name=name, local=json["local"])
 
 
 @dataclass
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
index 133e3a9b6f14..ba582ff498af 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
@@ -47,6 +47,7 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
             "--json",
             "--strict",
             "--expr",
+            "--read-write-mode",
             expr,
         ]
 
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
index 213a403a43f6..77bf08cd9a7d 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
@@ -201,12 +201,10 @@ def deploy_secrets(
         inputLines.append(f"{generator} {filename}")
 
     local = args.local is not None
-    script = backend.deployLocal if local else backend.deploy
+    script = backend.deployLocal if local else backend.deployRemote
     if script is None:
-        scriptName = "deployLocal" if local else "deploy"
-        raise VarsError(
-            f"Backend '{backend.name}' has no '{scriptName}' script, yet the generator ''{generator.name}' requires one"
-        )
+        scriptName = "deploy.local" if local else "deploy.remote"
+        raise VarsError(f"Backend '{backend.name}' has no '{scriptName}' script")
 
     binary = build_binary(script)
     try:
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
index 7ee39373a6bd..a0d8f50328c2 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
@@ -81,8 +81,8 @@ else
       delete = evalDeferredPackage backend.delete;
       list = evalDeferredPackage backend.list;
       fixup = evalDeferredPackage backend.fixup;
-      deploy = evalDeferredPackage backend.deploy;
-      deployLocal = evalDeferredPackage backend.deployLocal;
+      deploy.local = evalDeferredPackage backend.deploy.local;
+      deploy.remote = evalDeferredPackage backend.deploy.remote;
     }) cfg.generatorBackends;
 
     generators = lib.mapAttrs (_: generator: {
