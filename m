From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sudo-rs: escape special characters in sudoers commands
Date: Tue, 03 Nov 2026 16:29:02 +0000
Message-ID: <582742.patch.29ec014d781e@nixpkgs.nixlore.dev>
In-Reply-To: <582742@nixpkgs.nixlore.dev>
References: <582742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582742/commits/29ec014d781e4056a5dc9747e893d3967d2655c2
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo-rs.nix | 27 +++++++++++++++++++++++-
 nixos/tests/sudo-rs.nix            | 33 ++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 7965bbe3c7f3..15ee7ede3f2e 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -14,6 +14,27 @@ let
   toCommandOptionsString =
     options: "${lib.concatStringsSep ":" options}${lib.optionalString (lib.length options != 0) ":"} ";
 
+  escapeCommand =
+    builtins.replaceStrings
+      [
+        "\\\\"
+        "\\:"
+        "\\,"
+        "\\="
+        ":"
+        ","
+        "="
+      ]
+      [
+        "\\\\"
+        "\\:"
+        "\\,"
+        "\\="
+        "\\:"
+        "\\,"
+        "\\="
+      ];
+
   toCommandsString =
     commands:
     lib.concatStringsSep ", " (
@@ -22,7 +43,7 @@ let
         if (lib.isString command) then
           command
         else
-          "${toCommandOptionsString command.options}${command.command}"
+          "${toCommandOptionsString command.options}${escapeCommand command.command}"
       ) commands
     );
 
@@ -163,6 +184,10 @@ in
                           A command being either just a path to a binary to allow any arguments,
                           the full command with arguments pre-set or with `""` used as the argument,
                           not allowing arguments to the command at all.
+
+                          The characters `,`, `:` and `=` are escaped automatically,
+                          so they can be written as is in arguments.
+                          Sequences that are already escaped (`\,`, `\:`, `\=`, `\\`) are kept unchanged.
                         '';
                       };
 
diff --git a/nixos/tests/sudo-rs.nix b/nixos/tests/sudo-rs.nix
index 62891ed01d53..29a52826edf9 100644
--- a/nixos/tests/sudo-rs.nix
+++ b/nixos/tests/sudo-rs.nix
@@ -2,6 +2,7 @@
 { pkgs, ... }:
 let
   password = "helloworld";
+  echo = "${pkgs.coreutils}/bin/echo";
 in
 {
   name = "sudo-rs";
@@ -43,6 +44,9 @@ in
         test5 = {
           isNormalUser = true;
         };
+        test6 = {
+          isNormalUser = true;
+        };
       };
 
       security.sudo-rs = {
@@ -106,6 +110,27 @@ in
             ];
             runAs = "test1:barfoo";
           }
+
+          # Special characters (`:`, `,`, `=`) in commands must be escaped
+          # in the generated sudoers file.
+          {
+            users = [ "test6" ];
+            commands = [
+              {
+                command = "${echo} flake:nixpkgs";
+                options = [ "NOPASSWD" ];
+              }
+              {
+                command = "${echo} a,b=c";
+                options = [ "NOPASSWD" ];
+              }
+              {
+                # Already escaped by the user, must keep working.
+                command = "${echo} pre\\:escaped";
+                options = [ "NOPASSWD" ];
+              }
+            ];
+          }
         ];
       };
     };
@@ -157,6 +182,14 @@ in
       with subtest("test5 user should not be able to run commands under root"):
           machine.fail("sudo -u test5 sudo -n -u root true 2>/dev/null")
 
+      with subtest("commands with special characters should be allowed"):
+          machine.succeed("sudo -u test6 sudo -n ${echo} flake:nixpkgs")
+          machine.succeed("sudo -u test6 sudo -n ${echo} a,b=c")
+          machine.succeed("sudo -u test6 sudo -n ${echo} pre:escaped")
+
+      with subtest("commands with special characters should not match other arguments"):
+          machine.fail("sudo -u test6 sudo -n ${echo} flake:other 2>/dev/null")
+
       with subtest("users in wheel should be able to run sudo despite execWheelOnly"):
           strict.succeed('faketty -- su - admin -c "sudo -u root true"')
 
