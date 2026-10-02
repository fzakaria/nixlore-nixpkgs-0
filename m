From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nixos: rename file secrets contract `input`/`output` to `request`/`response`
Date: Fri, 02 Oct 2026 15:53:42 +0000
Message-ID: <569488.patch.3ef3fb8f6c47@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/3ef3fb8f6c472ea15bcbe8d9082d9936a87cb87f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`input` and `output` do not tell which side sets the value. With
`request` and `response`, the consumer requests the file permissions
and the provider responds with the file path. The same names apply on
the consumer and on the provider, so the wiring reads as:

```nix
testing.hardcoded-secret."stash-password".request = config.services.stash.passwordSecret.request;
services.stash.passwordSecret.response = config.testing.hardcoded-secret."stash-password".response;
```

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/services/web-apps/stash.nix  | 14 +++++++-------
 nixos/modules/testing/hardcoded-secret.nix | 16 ++++++++--------
 nixos/tests/contracts/filesecrets/test.nix | 12 ++++++------
 nixos/tests/stash.nix                      | 12 ++++++------
 4 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 3b8c124c83be..82a2111acb79 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -372,8 +372,8 @@ let
   # Type of the options that take a file secrets contract.
   secretContractType = types.submodule {
     options = {
-      input = mkOption {
-        description = "Input of the contract for file secrets.";
+      request = mkOption {
+        description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
         default = { };
         type = types.submodule {
           options = {
@@ -407,8 +407,8 @@ let
         };
       };
 
-      output = mkOption {
-        description = "Output of the contract for file secrets.";
+      response = mkOption {
+        description = "Response of the file secrets contract: the provider states where the file is.";
         type = types.submodule {
           options = {
             path = mkOption {
@@ -549,13 +549,13 @@ in
   config = mkIf cfg.enable {
     # A contract option that is set gives the path of its `*File` option.
     services.stash.passwordFile = mkIf (cfg.passwordSecret != null) (
-      mkDefault cfg.passwordSecret.output.path
+      mkDefault cfg.passwordSecret.response.path
     );
     services.stash.jwtSecretKeyFile = mkIf (cfg.jwtSecretKeySecret != null) (
-      mkDefault cfg.jwtSecretKeySecret.output.path
+      mkDefault cfg.jwtSecretKeySecret.response.path
     );
     services.stash.sessionStoreKeyFile = mkIf (cfg.sessionStoreKeySecret != null) (
-      mkDefault cfg.sessionStoreKeySecret.output.path
+      mkDefault cfg.sessionStoreKeySecret.response.path
     );
 
     assertions = [
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index e62531afebe3..433b0ed63436 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -30,7 +30,7 @@ in
     example = lib.literalExpression ''
       {
         mySecret = {
-          input = {
+          request = {
             user = "me";
             mode = "0400";
           };
@@ -43,8 +43,8 @@ in
         { name, ... }:
         {
           options = {
-            input = mkOption {
-              description = "Input of the contract for file secrets.";
+            request = mkOption {
+              description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
               type = lib.types.submodule {
                 options = {
                   mode = mkOption {
@@ -74,8 +74,8 @@ in
               };
             };
 
-            output = mkOption {
-              description = "Output of the contract for file secrets.";
+            response = mkOption {
+              description = "Response of the file secrets contract: the provider states where the file is.";
               default = { };
               type = lib.types.submodule {
                 options = {
@@ -119,7 +119,7 @@ in
       let
         source = writeText "hardcodedsecret_${n}_content" cfg'.content;
 
-        inherit (cfg') input output;
+        inherit (cfg') request response;
       in
       nameValuePair "hardcodedsecret_${n}" {
         description = "Hardcoded secret ${n}";
@@ -140,8 +140,8 @@ in
           RemainAfterExit = true;
         };
         script = ''
-          install -D -m ${input.mode} -o ${input.owner} -g ${input.group} \
-            ${source} "${output.path}"
+          install -D -m ${request.mode} -o ${request.owner} -g ${request.group} \
+            ${source} "${response.path}"
         '';
       }
     ) cfg;
diff --git a/nixos/tests/contracts/filesecrets/test.nix b/nixos/tests/contracts/filesecrets/test.nix
index 00d2bdf251df..d45b1930efb0 100644
--- a/nixos/tests/contracts/filesecrets/test.nix
+++ b/nixos/tests/contracts/filesecrets/test.nix
@@ -45,7 +45,7 @@ in
 
       config = lib.mkMerge [
         (setAttrByPath providerRoot {
-          input = {
+          request = {
             inherit (config.test) owner group mode;
           };
         })
@@ -62,26 +62,26 @@ in
     { nodes, ... }:
     let
       cfg = nodes.machine;
-      inherit (getAttrFromPath providerRoot nodes.machine) output;
+      inherit (getAttrFromPath providerRoot nodes.machine) response;
     in
     ''
-      owner = machine.succeed("stat -c '%U' ${output.path}").strip()
+      owner = machine.succeed("stat -c '%U' ${response.path}").strip()
       print(f"Got owner {owner}")
       if owner != "${cfg.test.owner}":
           raise Exception(f"Owner should be '${cfg.test.owner}' but got '{owner}'")
 
-      group = machine.succeed("stat -c '%G' ${output.path}").strip()
+      group = machine.succeed("stat -c '%G' ${response.path}").strip()
       print(f"Got group {group}")
       if group != "${cfg.test.group}":
           raise Exception(f"Group should be '${cfg.test.group}' but got '{group}'")
 
-      mode = str(int(machine.succeed("stat -c '%a' ${output.path}").strip()))
+      mode = str(int(machine.succeed("stat -c '%a' ${response.path}").strip()))
       print(f"Got mode {mode}")
       wantedMode = str(int("${cfg.test.mode}"))
       if mode != wantedMode:
           raise Exception(f"Mode should be '{wantedMode}' but got '{mode}'")
 
-      content = machine.succeed("cat ${output.path}").strip()
+      content = machine.succeed("cat ${response.path}").strip()
       print(f"Got content {content}")
       if content != "${cfg.test.content}":
           raise Exception(f"Content should be '${cfg.test.content}' but got '{content}'")
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 7383b50c45ef..d6b3bf758ee3 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -13,15 +13,15 @@ import ./make-test-python.nix (
       { config, ... }:
       {
         testing.hardcoded-secret."stash-password" = {
-          input = config.services.stash.passwordSecret.input;
+          request = config.services.stash.passwordSecret.request;
           content = "MyPassword";
         };
         testing.hardcoded-secret."jwt_secret_key" = {
-          input = config.services.stash.jwtSecretKeySecret.input;
+          request = config.services.stash.jwtSecretKeySecret.request;
           content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
         };
         testing.hardcoded-secret."session_store_key" = {
-          input = config.services.stash.sessionStoreKeySecret.input;
+          request = config.services.stash.sessionStoreKeySecret.request;
           content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
 
@@ -30,10 +30,10 @@ import ./make-test-python.nix (
           enable = true;
 
           username = "test";
-          passwordSecret.output = config.testing.hardcoded-secret."stash-password".output;
+          passwordSecret.response = config.testing.hardcoded-secret."stash-password".response;
 
-          jwtSecretKeySecret.output.path = config.testing.hardcoded-secret."jwt_secret_key".output.path;
-          sessionStoreKeySecret.output.path = config.testing.hardcoded-secret."session_store_key".output.path;
+          jwtSecretKeySecret.response.path = config.testing.hardcoded-secret."jwt_secret_key".response.path;
+          sessionStoreKeySecret.response.path = config.testing.hardcoded-secret."session_store_key".response.path;
 
           plugins =
             let
