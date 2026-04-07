From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] nixos/userdbd: optionalAttrs for services.openssh config set
Date: Tue, 07 Apr 2026 21:43:49 +0000
Message-ID: <507740.patch.94c885ef3441@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/94c885ef3441f023a0158470e8a9ebf43a1cefd7
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

userdbd.nix sets services.openssh.authorizedKeysCommand, defined in
services/networking/ssh/sshd.nix.
---
 nixos/modules/system/boot/systemd/userdbd.nix | 98 +++++++++++--------
 1 file changed, 55 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/userdbd.nix b/nixos/modules/system/boot/systemd/userdbd.nix
index 8f88f0960433..25b2fcca9f2b 100644
--- a/nixos/modules/system/boot/systemd/userdbd.nix
+++ b/nixos/modules/system/boot/systemd/userdbd.nix
@@ -1,4 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  options,
+  ...
+}:
 
 let
   cfg = config.services.userdbd;
@@ -30,55 +35,62 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    assertions = lib.singleton {
-      assertion = cfg.enableSSHSupport -> config.security.enableWrappers;
-      message = "OpenSSH userdb integration requires security wrappers.";
-    };
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        assertions = lib.singleton {
+          assertion = cfg.enableSSHSupport -> config.security.enableWrappers;
+          message = "OpenSSH userdb integration requires security wrappers.";
+        };
 
-    warnings = lib.optional (lib.length highSystemUsers > 0 && !cfg.silenceHighSystemUsers) ''
-      The following system users have UIDs higher than 1000:
+        warnings = lib.optional (lib.length highSystemUsers > 0 && !cfg.silenceHighSystemUsers) ''
+          The following system users have UIDs higher than 1000:
 
-      ${lib.concatLines (lib.map (user: user.name) highSystemUsers)}
+          ${lib.concatLines (lib.map (user: user.name) highSystemUsers)}
 
-      These users will be recognized by systemd-userdb as "regular" users, not
-      "system" users. This will affect programs that query regular users, such
-      as systemd-homed, which will not run the first boot user creation flow,
-      as regular users already exist.
+          These users will be recognized by systemd-userdb as "regular" users, not
+          "system" users. This will affect programs that query regular users, such
+          as systemd-homed, which will not run the first boot user creation flow,
+          as regular users already exist.
 
-      To fix this issue, please remove or redefine these system users to have
-      UIDs below 1000. For Nix build users, it's possible to adjust the base
-      build user ID using the `ids.uids.nixbld` option, however care must be
-      taken to avoid collisions with UIDs of other services. Alternatively, you
-      may enable the `auto-allocate-uids` experimental feature and option in
-      the Nix configuration to avoid creating these users, however please note
-      that this option is experimental and subject to change.
+          To fix this issue, please remove or redefine these system users to have
+          UIDs below 1000. For Nix build users, it's possible to adjust the base
+          build user ID using the `ids.uids.nixbld` option, however care must be
+          taken to avoid collisions with UIDs of other services. Alternatively, you
+          may enable the `auto-allocate-uids` experimental feature and option in
+          the Nix configuration to avoid creating these users, however please note
+          that this option is experimental and subject to change.
 
-      Alternatively, to acknowledge and silence this warning, set
-      `services.userdbd.silenceHighSystemUsers` to true.
-    '';
+          Alternatively, to acknowledge and silence this warning, set
+          `services.userdbd.silenceHighSystemUsers` to true.
+        '';
 
-    systemd.additionalUpstreamSystemUnits = [
-      "systemd-userdbd.socket"
-      "systemd-userdbd.service"
-    ];
+        systemd.additionalUpstreamSystemUnits = [
+          "systemd-userdbd.socket"
+          "systemd-userdbd.service"
+        ];
 
-    systemd.sockets.systemd-userdbd.wantedBy = [ "sockets.target" ];
+        systemd.sockets.systemd-userdbd.wantedBy = [ "sockets.target" ];
 
-    # OpenSSH requires AuthorizedKeysCommand to be owned only by root.
-    # Referencing `userdbctl` directly from the Nix store won't work, as
-    # `/nix/store` is owned by the `nixbld` group.
-    security.wrappers = lib.mkIf cfg.enableSSHSupport {
-      userdbctl = {
-        owner = "root";
-        group = "root";
-        source = lib.getExe' config.systemd.package "userdbctl";
-      };
-    };
+        # OpenSSH requires AuthorizedKeysCommand to be owned only by root.
+        # Referencing `userdbctl` directly from the Nix store won't work, as
+        # `/nix/store` is owned by the `nixbld` group.
+        security.wrappers = lib.mkIf cfg.enableSSHSupport {
+          userdbctl = {
+            owner = "root";
+            group = "root";
+            source = lib.getExe' config.systemd.package "userdbctl";
+          };
+        };
 
-    services.openssh = lib.mkIf cfg.enableSSHSupport {
-      authorizedKeysCommand = "/run/wrappers/bin/userdbctl ssh-authorized-keys %u";
-      authorizedKeysCommandUser = "root";
-    };
-  };
+      }
+
+      (lib.optionalAttrs (options ? services.openssh) {
+        services.openssh = lib.mkIf cfg.enableSSHSupport {
+          authorizedKeysCommand = "/run/wrappers/bin/userdbctl ssh-authorized-keys %u";
+          authorizedKeysCommandUser = "root";
+        };
+      })
+    ]
+  );
 }
