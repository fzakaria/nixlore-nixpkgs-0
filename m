From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/openssh: test PAM-disabled password authentication
Date: Sun, 08 Nov 2026 02:42:33 +0000
Message-ID: <584802.patch.6f754115651c@nixpkgs.nixlore.dev>
In-Reply-To: <584802@nixpkgs.nixlore.dev>
References: <584802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584802/commits/6f754115651cfa6da9360483a309f96a844673f9
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a user with a yescrypt hash to the server-no-pam node and
check that the correct password is accepted and a wrong password is
rejected.  Without libcrypt linkage this test fails because OpenSSL's
crypt() cannot verify our hash.
---
 nixos/tests/openssh.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 161191b6350c..43b070d1d3e9 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -7,6 +7,9 @@ let
     snakeOilEd25519PrivateKey
     snakeOilEd25519PublicKey
     ;
+
+  testPassword = "openssh-test-password";
+  testPasswordHash = "$y$j9T$.FxT3KO939TJ/kuAtMf6M0$bMq1RYjIyWisM2B1TcYQll2I6xRHcZqupu.u.jssa4C";
 in
 {
   name = "openssh";
@@ -244,6 +247,10 @@ in
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilPublicKey
         ];
+        users.users.passworduser = {
+          isNormalUser = true;
+          hashedPassword = testPasswordHash;
+        };
       };
 
     server-null-pam =
@@ -299,8 +306,9 @@ in
       };
 
     client =
-      { ... }:
+      { pkgs, ... }:
       {
+        environment.systemPackages = [ pkgs.sshpass ];
         virtualisation.vlans = [
           1
           2
@@ -454,6 +462,15 @@ in
             timeout=30
         )
 
+        client.succeed(
+            "sshpass -p ${testPassword} ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no passworduser@server-no-pam true",
+            timeout=30
+        )
+        client.fail(
+            "sshpass -p wrong-password ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no passworduser@server-no-pam true",
+            timeout=30
+        )
+
     with subtest("null-pam"):
         client.succeed(
             "cat ${snakeOilPrivateKey} > privkey.snakeoil"
