From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/tests/contracts: make the file secrets content check optional
Date: Fri, 02 Oct 2026 15:53:49 +0000
Message-ID: <569488.patch.1a08a99c5d03@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488/commits/1a08a99c5d03d4941b05e18661459c10b47e75cd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file secrets contract does not set the content of the secret. Some
providers generate the content, for example as a random password. Thus
the shared test cannot know the content for each provider.

Now `test.content` is `null` by default, and the test checks the content
only if a value is set. The `hardcoded-secret` test sets the content, thus
it still checks it.
---
 nixos/tests/contracts/filesecrets/hardcoded-secret.nix | 1 +
 nixos/tests/contracts/filesecrets/test.nix             | 8 ++++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index 09b83f87addf..5bd638329fa9 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -24,6 +24,7 @@ test {
         # fails when the provider sets the owner before the user exists.
         test.owner = "secretowner";
         test.group = "secretgroup";
+        test.content = "a super secret secret!";
         testing.hardcoded-secret.fileSecrets.mysecret.providerOptions.content = config.test.content;
       }
     )
diff --git a/nixos/tests/contracts/filesecrets/test.nix b/nixos/tests/contracts/filesecrets/test.nix
index d45b1930efb0..325282bef052 100644
--- a/nixos/tests/contracts/filesecrets/test.nix
+++ b/nixos/tests/contracts/filesecrets/test.nix
@@ -37,9 +37,11 @@ in
           default = "0400";
         };
 
+        # Some providers generate the content, thus the test cannot know it.
+        # If `null`, the test does not check the content.
         content = mkOption {
-          type = types.str;
-          default = "a super secret secret!";
+          type = types.nullOr types.str;
+          default = null;
         };
       };
 
@@ -81,6 +83,8 @@ in
       if mode != wantedMode:
           raise Exception(f"Mode should be '{wantedMode}' but got '{mode}'")
 
+    ''
+    + lib.optionalString (cfg.test.content != null) ''
       content = machine.succeed("cat ${response.path}").strip()
       print(f"Got content {content}")
       if content != "${cfg.test.content}":
