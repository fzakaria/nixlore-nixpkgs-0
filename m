From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sudo: escape special characters in sudoers commands
Date: Tue, 03 Nov 2026 16:13:31 +0000
Message-ID: <582735.patch.e11925b26579@nixpkgs.nixlore.dev>
In-Reply-To: <582735@nixpkgs.nixlore.dev>
References: <582735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582735/commits/e11925b2657985c29afbf13b1dbbe31245f2f25f
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo.nix | 27 ++++++++++++++++++++++++-
 nixos/tests/sudo.nix            | 35 +++++++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 150dd963d106..9d45958443cd 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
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
 
@@ -167,6 +188,10 @@ in
                           A command being either just a path to a binary to allow any arguments,
                           the full command with arguments pre-set or with `""` used as the argument,
                           not allowing arguments to the command at all.
+
+                          The characters `,`, `:` and `=` are escaped automatically,
+                          so they can be written as is in arguments.
+                          Sequences that are already escaped (`\,`, `\:`, `\=`, `\\`) are kept unchanged.
                         '';
                       };
 
diff --git a/nixos/tests/sudo.nix b/nixos/tests/sudo.nix
index 13246be95289..2ad7c9afabbd 100644
--- a/nixos/tests/sudo.nix
+++ b/nixos/tests/sudo.nix
@@ -4,6 +4,9 @@ let
   password = "helloworld";
 in
 { lib, pkgs, ... }:
+let
+  echo = lib.getExe' pkgs.coreutils "echo";
+in
 {
   name = "sudo";
   meta.maintainers = pkgs.sudo.meta.maintainers;
@@ -43,6 +46,9 @@ in
         test5 = {
           isNormalUser = true;
         };
+        test6 = {
+          isNormalUser = true;
+        };
       };
 
       security.sudo = {
@@ -117,6 +123,27 @@ in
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
@@ -172,6 +199,14 @@ in
     with subtest("users in group 'barfoo' should not be able to keep their environment"):
         machine.fail("sudo -u test3 sudo -n -E -u root true")
 
+    with subtest("commands with special characters should be allowed"):
+        machine.succeed("sudo -u test6 sudo -n ${echo} flake:nixpkgs")
+        machine.succeed("sudo -u test6 sudo -n ${echo} a,b=c")
+        machine.succeed("sudo -u test6 sudo -n ${echo} pre:escaped")
+
+    with subtest("commands with special characters should not match other arguments"):
+        machine.fail("sudo -u test6 sudo -n ${echo} flake:other")
+
     with subtest("users in wheel should be able to run sudo despite execWheelOnly"):
         strict.succeed('su - admin -c "sudo -u root true"')
 
