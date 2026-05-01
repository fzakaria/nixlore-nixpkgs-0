From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: fix custom baseDirectory
Date: Fri, 01 May 2026 14:18:55 +0000
Message-ID: <487050.c4359720984@nixpkgs.nixlore.dev>
In-Reply-To: <487050@nixpkgs.nixlore.dev>
References: <487050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487050#issuecomment-4359720984
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose the following additional changes:
- only generate the group and user if it is needed (the baseDir is altered)
  - also dont generate config for the group/user if their name differs from the default (to avoid interfering with config where someone provides a custom user)
- add a nixos-test case for the changed baseDirectory situation

below the two git patches
## contitional user/group + docs
```patch
diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
index 902b164a5d70..a85295f57b49 100644
--- a/nixos/modules/services/misc/anki-sync-server.nix
+++ b/nixos/modules/services/misc/anki-sync-server.nix
@@ -55,13 +55,13 @@ in
     user = mkOption {
       type = types.str;
       default = "anki";
-      description = "The user to run anki-sync-server as.";
+      description = "The user to run anki-sync-server as. Note: if the user differs from the default value it will not be automatically created";
     };

     group = mkOption {
       type = types.str;
       default = "anki";
-      description = "The group to run anki-sync-server as.";
+      description = "The group to run anki-sync-server as. Note: if the user differs from the default value it will not be automatically created";
     };

     port = mkOption {
@@ -76,6 +76,8 @@ in
       description = ''
         Base directory where user(s) synchronized data will be stored.

+        Note: changing the base directory will cause a static user and group to be allocated by default which will own the directory.
+
         See `man systemd.unit` and search for `%S` for more information.
       '';
     };
@@ -136,15 +138,16 @@ in
     ];
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];

-    users = {
-      users.${cfg.user} = {
+    users.users = lib.mkIf (cfg.user == "anki" && cfg.baseDirectory != defaultBaseDirectory) {
+      ${cfg.user} = {
         name = cfg.user;
         description = lib.mkDefault "ank-sync-server user";
         isSystemUser = true;
         group = cfg.group;
       };
-
-      groups.${cfg.group} = { };
+    };
+    users.groups = lib.mkIf (cfg.group == "anki" && cfg.baseDirectory != defaultBaseDirectory) {
+      ${cfg.group} = { };
     };

     systemd = {
```
## test cases
```patch
diff --git a/nixos/tests/anki-sync-server.nix b/nixos/tests/anki-sync-server.nix
index 014e876fa5ec..63b6a04830b1 100644
--- a/nixos/tests/anki-sync-server.nix
+++ b/nixos/tests/anki-sync-server.nix
@@ -67,6 +67,23 @@ in
     };
   };

+  nodes.machineAltDir = {
+    services.anki-sync-server = {
+      enable = true;
+      baseDirectory = "/srv/anki-sync-server";
+      users = [
+        {
+          username = "user";
+          password = "password";
+        }
+        {
+          username = "passfileuser";
+          passwordFile = testPasswordFile;
+        }
+      ];
+    };
+  };
+
   testScript = ''
     start_all()

@@ -77,5 +94,13 @@ in

     with subtest("Can sync"):
         machine.succeed("${ankiSyncTest}")
+
+    with subtest("alt base dir: Server starts successfully"):
+        # service won't start without users
+        machineAltDir.wait_for_unit("anki-sync-server.service")
+        machine.wait_for_open_port(27701)
+
+    with subtest("alt base dir: Can sync"):
+        machineAltDir.succeed("${ankiSyncTest}")
   '';
 }
```
