From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] nixos/testing/hardcoded-secret: write secrets in services
Date: Fri, 03 Apr 2026 16:53:30 +0000
Message-ID: <506343.patch.b40f8221b1ad@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/b40f8221b1ad96afac2f9a165ea9777667162191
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
A new test does the same check with `userborn`.
Without this change, the new test fails.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/modules/testing/hardcoded-secret.nix    | 38 +++++++++++++++----
 nixos/tests/contracts/default.nix             |  1 +
 .../filesecrets/hardcoded-secret-userborn.nix |  8 ++++
 .../filesecrets/hardcoded-secret.nix          |  4 ++
 4 files changed, 43 insertions(+), 8 deletions(-)
 create mode 100644 nixos/tests/contracts/filesecrets/hardcoded-secret-userborn.nix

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
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
index 548829012fc8..657ca314887b 100644
--- a/nixos/tests/contracts/default.nix
+++ b/nixos/tests/contracts/default.nix
@@ -1,4 +1,5 @@
 { runTest }:
 {
   filesecrets-hardcoded-secret = runTest ./filesecrets/hardcoded-secret.nix;
+  filesecrets-hardcoded-secret-userborn = runTest ./filesecrets/hardcoded-secret-userborn.nix;
 }
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret-userborn.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret-userborn.nix
new file mode 100644
index 000000000000..7671b185efb5
--- /dev/null
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret-userborn.nix
@@ -0,0 +1,8 @@
+# `userborn` creates the users after activation.
+# Thus the provider must set the owner of the secret after `userborn` runs.
+{ lib, ... }:
+{
+  imports = [ ./hardcoded-secret.nix ];
+  name = lib.mkForce "contracts_filesecrets_contracts-secrets-hardcoded-secret-userborn";
+  nodes.machine.services.userborn.enable = true;
+}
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
