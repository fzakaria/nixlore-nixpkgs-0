From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/amazon-init: skip Nix user data when the system can't rebuild
Date: Thu, 19 Nov 2026 21:21:45 +0000
Message-ID: <590611.patch.7cf172f5b1f2@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/7cf172f5b1f2a395aabd106d51522cf001ad7272
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/virtualisation/amazon-init.nix | 32 +++++++++++++-------
 nixos/tests/ec2-image.nix                    | 14 +++++++++
 2 files changed, 35 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index d7ada20e0b0b..cf36a7c7bace 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -9,6 +9,8 @@ with lib;
 
 let
   cfg = config.virtualisation.amazon-init;
+  # Nix user data ends in `nixos-rebuild switch`.
+  canRebuild = config.nix.enable && config.system.switch.enable;
 
   script = ''
     #!${pkgs.runtimeShell} -eu
@@ -17,17 +19,21 @@ let
 
     export HOME=/root
     export PATH=${
-      pkgs.lib.makeBinPath [
-        config.nix.package
-        config.systemd.package
-        pkgs.gnugrep
-        pkgs.git
-        pkgs.gnutar
-        pkgs.gzip
-        pkgs.gnused
-        pkgs.xz
-        config.system.build.nixos-rebuild
-      ]
+      pkgs.lib.makeBinPath (
+        [
+          config.systemd.package
+          pkgs.gnugrep
+          pkgs.gnutar
+          pkgs.gzip
+          pkgs.gnused
+          pkgs.xz
+        ]
+        ++ optionals canRebuild [
+          config.nix.package
+          pkgs.git
+          config.system.build.nixos-rebuild
+        ]
+      )
     }:$PATH
     export NIX_PATH=nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
 
@@ -48,6 +54,10 @@ let
       # copy it over. Also, look for a magic three-hash comment and set
       # that as the channel.
       if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
+        ${optionalString (!canRebuild) ''
+          echo "user data looks like a Nix expression, but this system can't rebuild itself; ignoring"
+          exit
+        ''}
         channels="$(grep '^###' "$userData" | sed 's|###\s*||')"
         while IFS= read -r channel; do
           echo "writing channel: $channel"
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index afedaae89e73..3cd6d83fcb93 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -439,6 +439,20 @@ in
                 machine.succeed("test -e /root/.nix-defexpr/channels/nixos/default.nix", "test $(stat -c %a /root) = 700")
               ''}
 
+          if not nix_enabled:
+              with subtest("amazon-init without Nix"):
+                  def run_amazon_init(user_data):
+                      with open(user_data_path, "w") as f:
+                          f.write(user_data)
+                      machine.succeed("systemctl reset-failed fetch-ec2-metadata; systemctl restart fetch-ec2-metadata")
+                      machine.succeed("systemctl restart amazon-init")
+                      return machine.succeed("journalctl -u amazon-init -b --no-pager")
+
+                  journal = run_amazon_init("{ ... }: { }\n")
+                  assert "can't rebuild itself; ignoring" in journal, journal
+                  run_amazon_init("#!/bin/sh\ntouch /run/user-data-ran\n")
+                  machine.succeed("test -e /run/user-data-ran")
+
           with subtest("Decompression of gzip-compressed user-data"):
               import gzip as gzip_mod
               test_data = b"#!/bin/bash\necho gzip-decompression-test\n"
