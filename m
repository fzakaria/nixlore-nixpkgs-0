From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/testing/hardcoded-secret: write secrets in services
Date: Fri, 02 Oct 2026 15:53:41 +0000
Message-ID: <569488.patch.2744f33fb821@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/2744f33fb82186374a606d7bfbd9ac02d2221c19
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provider wrote each secret in an activation script.
An activation script can run before the owner of the secret exists.
With `systemd-sysusers` or `userborn`, the users are created after activation,
thus `chown` fails with `invalid user`.
With the Perl user creation, the script ran after `users` only because
activation scripts without dependencies run in alphabetical order.

Now a oneshot service writes each secret.
The service runs after `systemd-sysusers.service` and `userborn.service`,
and before `sysinit.target`.
Thus each secret exists before all services that have default dependencies,
such as the consumers of the secret.

The test now uses an owner and group that are not `root`.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/testing/hardcoded-secret.nix    | 38 +++++++++++++++----
 .../filesecrets/hardcoded-secret.nix          |  4 ++
 2 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index f553576868aa..e62531afebe3 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -108,20 +108,42 @@ in
   };
 
   config = {
-    system.activationScripts = mapAttrs' (
+    # Write each secret in a service and not in an activation script.
+    # An activation script can run before the owner of the secret exists:
+    # activation scripts without dependencies run in alphabetical order,
+    # and `systemd-sysusers` and `userborn` create users after activation.
+    # The services run before `sysinit.target`, thus before all services
+    # that have default dependencies, such as the consumers of the secrets.
+    systemd.services = mapAttrs' (
       n: cfg':
       let
         source = writeText "hardcodedsecret_${n}_content" cfg'.content;
 
         inherit (cfg') input output;
       in
-      nameValuePair "hardcodedsecret_${n}" ''
-        mkdir -p "$(dirname "${output.path}")"
-        touch "${output.path}"
-        chmod ${input.mode} "${output.path}"
-        chown ${input.owner}:${input.group} "${output.path}"
-        cp ${source} "${output.path}"
-      ''
+      nameValuePair "hardcodedsecret_${n}" {
+        description = "Hardcoded secret ${n}";
+        wantedBy = [ "sysinit.target" ];
+        after = [
+          "local-fs.target"
+          "systemd-sysusers.service"
+          "userborn.service"
+        ];
+        before = [
+          "sysinit.target"
+          "shutdown.target"
+        ];
+        conflicts = [ "shutdown.target" ];
+        unitConfig.DefaultDependencies = false;
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = ''
+          install -D -m ${input.mode} -o ${input.owner} -g ${input.group} \
+            ${source} "${output.path}"
+        '';
+      }
     ) cfg;
   };
 }
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index 1cd2ca0744e2..953147676608 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -19,6 +19,10 @@ test {
     (
       { config, ... }:
       {
+        # A user and group that the configuration creates, so that the test
+        # fails when the provider sets the owner before the user exists.
+        test.owner = "secretowner";
+        test.group = "secretgroup";
         testing.hardcoded-secret.mysecret.content = config.test.content;
       }
     )
