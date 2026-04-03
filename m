From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] nixos: rename file secrets contract `input`/`output` to `request`/`response`
Date: Fri, 03 Apr 2026 16:53:33 +0000
Message-ID: <506343.patch.2bb7c636581d@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/2bb7c636581d731f36e90d9638197810cd123ef9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`input` and `output` do not tell which side sets the value. With
`request` and `response`, the consumer requests the file permissions
and the provider responds with the file path. The same names apply on
the consumer and on the provider, so the wiring reads as:

```nix
testing.hardcoded-secret."stash-password".request = config.services.stash.passwordFile.request;
services.stash.passwordFile.response = config.testing.hardcoded-secret."stash-password".response;
```

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_01C1cyFmsXJdW4oEaqPAdXBz
---
 nixos/modules/services/web-apps/stash.nix  | 10 +++++-----
 nixos/modules/testing/hardcoded-secret.nix | 16 ++++++++--------
 nixos/tests/contracts/filesecrets/test.nix | 12 ++++++------
 nixos/tests/stash.nix                      | 12 ++++++------
 4 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 09bee513fc04..d9f648ab75fa 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -371,8 +371,8 @@ let
     let
       contractSecretsType = types.submodule {
         options = {
-          input = mkOption {
-            description = "Input of the contract for file secrets.";
+          request = mkOption {
+            description = "Request of the file secrets contract: the consumer states the file permissions it needs.";
             default = { };
             type = types.submodule {
               options = {
@@ -406,8 +406,8 @@ let
             };
           };
 
-          output = mkOption {
-            description = "Output of the contract for file secrets.";
+          response = mkOption {
+            description = "Response of the file secrets contract: the provider states where the file is.";
             type = types.submodule {
               options = {
                 path = mkOption {
@@ -431,7 +431,7 @@ let
     ];
 
   # A secret option holds either a plain path or a file secrets contract.
-  secretPath = secret: if builtins.isAttrs secret then secret.output.path else secret;
+  secretPath = secret: if builtins.isAttrs secret then secret.response.path else secret;
 in
 {
   meta = {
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
index 119072363ccc..7ebc517cabe7 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -17,10 +17,10 @@ import ./make-test-python.nix (
           enable = true;
 
           username = "test";
-          passwordFile.output = config.testing.hardcoded-secret."stash-password".output;
+          passwordFile.response = config.testing.hardcoded-secret."stash-password".response;
 
-          jwtSecretKey.output.path = config.testing.hardcoded-secret."jwt_secret_key".output.path;
-          sessionStoreKey.output.path = config.testing.hardcoded-secret."session_store_key".output.path;
+          jwtSecretKey.response.path = config.testing.hardcoded-secret."jwt_secret_key".response.path;
+          sessionStoreKey.response.path = config.testing.hardcoded-secret."session_store_key".response.path;
 
           plugins =
             let
@@ -66,15 +66,15 @@ import ./make-test-python.nix (
           };
         };
         testing.hardcoded-secret."stash-password" = {
-          input = config.services.stash.passwordFile.input;
+          request = config.services.stash.passwordFile.request;
           content = "MyPassword";
         };
         testing.hardcoded-secret."jwt_secret_key" = {
-          input = config.services.stash.jwtSecretKey.input;
+          request = config.services.stash.jwtSecretKey.request;
           content = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
         };
         testing.hardcoded-secret."session_store_key" = {
-          input = config.services.stash.sessionStoreKey.input;
+          request = config.services.stash.sessionStoreKey.request;
           content = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
         };
       };
