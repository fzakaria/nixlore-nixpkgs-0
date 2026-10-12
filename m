From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/61] nixos/openssh: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:38 +0000
Message-ID: <573038.patch.af96c2780895@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/af96c2780895415f719c9b85540fab13e7aadb5c
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-ssh.nix | 77 +-----------------------
 1 file changed, 2 insertions(+), 75 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 7e53a7d93b7d..febd93d66f3c 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  pkgs,
   ...
 }:
 
@@ -10,7 +9,6 @@ with lib;
 let
 
   cfg = config.boot.initrd.network.ssh;
-  shell = if cfg.shell == null then "/bin/ash" else cfg.shell;
   inherit (config.programs.ssh) package;
 
   enabled =
@@ -208,11 +206,6 @@ in
             ''
         }
 
-        ${optionalString (!config.boot.initrd.systemd.enable) ''
-          SshdAuthPath /bin/sshd-auth
-          SshdSessionPath /bin/sshd-session
-        ''}
-
         ${cfg.extraConfig}
       '';
     in
@@ -233,81 +226,15 @@ in
         }
       ];
 
-      warnings = lib.optional (config.boot.initrd.systemd.enable && cfg.shell != null) ''
+      warnings = lib.optional (cfg.shell != null) ''
         Please set 'boot.initrd.systemd.users.root.shell' instead of 'boot.initrd.network.ssh.shell'
       '';
 
-      boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-        copy_bin_and_libs ${package}/bin/sshd
-        copy_bin_and_libs ${package}/libexec/sshd-auth
-        copy_bin_and_libs ${package}/libexec/sshd-session
-        cp -pv ${pkgs.glibc.out}/lib/libnss_files.so.* $out/lib
-      '';
-
-      boot.initrd.extraUtilsCommandsTest = mkIf (!config.boot.initrd.systemd.enable) ''
-        # sshd requires a host key to check config, so we pass in the test's
-        tmpkey="$(mktemp initrd-ssh-testkey.XXXXXXXXXX)"
-        cp "${../../../tests/initrd-network-ssh/ssh_host_ed25519_key}" "$tmpkey"
-        # keys from Nix store are world-readable, which sshd doesn't like
-        chmod 600 "$tmpkey"
-        echo -n ${escapeShellArg sshdConfig} |
-          $out/bin/sshd -t -f /dev/stdin \
-          -h "$tmpkey"
-        rm "$tmpkey"
-      '';
-
-      boot.initrd.network.postCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-        echo '${shell}' > /etc/shells
-        echo 'root:x:0:0:root:/root:${shell}' > /etc/passwd
-        echo 'sshd:x:1:1:sshd:/var/empty:/bin/nologin' >> /etc/passwd
-        echo 'passwd: files' > /etc/nsswitch.conf
-
-        mkdir -p /var/log /var/empty
-        touch /var/log/lastlog
-
-        mkdir -p /etc/ssh
-        echo -n ${escapeShellArg sshdConfig} > /etc/ssh/sshd_config
-
-        echo "export PATH=$PATH" >> /etc/profile
-        echo "export LD_LIBRARY_PATH=$LD_LIBRARY_PATH" >> /etc/profile
-
-        mkdir -p /root/.ssh
-        ${concatStrings (
-          map (key: ''
-            echo ${escapeShellArg key} >> /root/.ssh/authorized_keys
-          '') cfg.authorizedKeys
-        )}
-        ${concatStrings (
-          map (keyFile: ''
-            cat ${keyFile} >> /root/.ssh/authorized_keys
-          '') cfg.authorizedKeyFiles
-        )}
-
-        ${flip concatMapStrings cfg.hostKeys (path: ''
-          # keys from Nix store are world-readable, which sshd doesn't like
-          chmod 0600 "${initrdKeyPath path}"
-        '')}
-
-        /bin/sshd -e
-      '';
-
-      boot.initrd.postMountCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-        # Stop sshd cleanly before stage 2.
-        #
-        # If you want to keep it around to debug post-mount SSH issues,
-        # run `touch /.keep_sshd` (either from an SSH session or in
-        # another initrd hook like preDeviceCommands).
-        if ! [ -e /.keep_sshd ]; then
-          pkill -x sshd
-        fi
-      '';
-
       boot.initrd.secrets = listToAttrs (
         map (path: nameValuePair (initrdKeyPath path) path) cfg.hostKeys
       );
 
-      # Systemd initrd stuff
-      boot.initrd.systemd = mkIf config.boot.initrd.systemd.enable {
+      boot.initrd.systemd = {
         users.sshd = {
           uid = 1;
           group = "sshd";
