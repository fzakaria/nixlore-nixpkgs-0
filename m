From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sabnzbd: add secretValues option
Date: Tue, 07 Jul 2026 22:21:44 +0000
Message-ID: <539396.patch.92c671367c21@nixpkgs.nixlore.dev>
In-Reply-To: <539396@nixpkgs.nixlore.dev>
References: <539396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539396/commits/92c671367c21c8c0e578fac51dabd9412ea8d522
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a more fine grained alternative to secretFiles.

(cherry picked from commit 535f0c892030aac00155c12c834610df7bee9793)
---
 .../services/networking/sabnzbd/default.nix   | 28 +++++++++++++++++++
 nixos/tests/sabnzbd-module.nix                | 23 +++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index d4a894faf96f..41a50cc061db 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -164,6 +164,28 @@ in
         default = [ ];
       };
 
+      secretValues = mkOption {
+        type = with types; attrsOf path;
+        description = ''
+          Attrset of patterns in the settings that should be replaced at
+          runtime, just before the service starts, with values read from the
+          given files. The files must be readable by the service user.
+
+          Compared to the secretFiles option, secretValues allows having the
+          full settings structure in Nix, and only externalizing the secret
+          values themselves.
+        '';
+        default = { };
+        example = lib.literalExpression ''
+          {
+            "@my_server_password@" = "/run/secrets/my_server_password";
+            "@my_server_username@" = "/run/secrets/my_server_username";
+            "@sabnzbd_api_key@" = "/run/secrets/sabnzbd_api_key";
+            "@sabnzbd_nzb_key@" = "/run/secrets/sabnzbd_nzb_key";
+          }
+        '';
+      };
+
       allowConfigWrite = mkOption {
         type = types.bool;
         description = ''
@@ -548,6 +570,12 @@ in
             "''${files[@]}" \
             > "$tmpfile"
 
+          ${lib.concatStringsSep "\n" (
+            lib.mapAttrsToList (n: v: ''
+              "${lib.getExe pkgs.replace-secret}" "${n}" "${v}" "$tmpfile"
+            '') cfg.secretValues
+          )}
+
           install -D \
             -m ${if cfg.allowConfigWrite then "600" else "400"} \
             -o '${cfg.user}' -g '${cfg.group}' \
diff --git a/nixos/tests/sabnzbd-module.nix b/nixos/tests/sabnzbd-module.nix
index 3eb9bd21e2ff..4398c5401832 100644
--- a/nixos/tests/sabnzbd-module.nix
+++ b/nixos/tests/sabnzbd-module.nix
@@ -105,6 +105,26 @@ in
       };
     };
 
+  nodes.with_secret_values =
+    { pkgs, ... }:
+    {
+      config = {
+        services.sabnzbd = {
+          enable = true;
+          settings = {
+            misc.api_key = "@api_key@";
+            misc.nzb_key = "@nzb_key@";
+          };
+          secretValues = {
+            # Just for testing; don't use world readable files from the Nix
+            # store in production!
+            "@api_key@" = builtins.toFile "api_key" "dummyapikey";
+            "@nzb_key@" = builtins.toFile "nzb_key" "dummynzbkey";
+          };
+        };
+      };
+    };
+
   testScript = ''
     def wait_for_up(m):
       m.wait_for_unit("sabnzbd.service")
@@ -113,9 +133,12 @@ in
     wait_for_up(machine)
     wait_for_up(with_writeable_config)
     wait_for_up(with_raw_config_file)
+    wait_for_up(with_secret_values)
 
     machine.succeed("do_test")
     with_writeable_config.succeed("do_test")
     with_raw_config_file.succeed("do_test_2")
+    with_secret_values.succeed("grep dummyapikey /var/lib/sabnzbd/sabnzbd.ini")
+    with_secret_values.succeed("grep dummynzbkey /var/lib/sabnzbd/sabnzbd.ini")
   '';
 }
