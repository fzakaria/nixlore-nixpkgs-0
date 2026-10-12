From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/61] nixos/swraid: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:39 +0000
Message-ID: <573038.patch.2fe3f65e94c3@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/2fe3f65e94c3cb9ba51c9540f07fa4033ac833b0
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/swraid.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
index 556bb45a456b..d2acfa914a9d 100644
--- a/nixos/modules/tasks/swraid.nix
+++ b/nixos/modules/tasks/swraid.nix
@@ -79,22 +79,6 @@ in
         "raid456"
       ];
 
-      extraUdevRulesCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-        cp -v ${pkgs.mdadm}/lib/udev/rules.d/*.rules $out/
-      '';
-
-      extraUtilsCommands = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-        # Add RAID mdadm tool.
-        copy_bin_and_libs ${pkgs.mdadm}/sbin/mdadm
-        copy_bin_and_libs ${pkgs.mdadm}/sbin/mdmon
-      '';
-
-      extraUtilsCommandsTest = lib.mkIf (!config.boot.initrd.systemd.enable) ''
-        $out/bin/mdadm --version
-      '';
-
-      extraFiles."/etc/mdadm.conf".source = pkgs.writeText "mdadm.conf" mdadm_conf.text;
-
       systemd = {
         contents."/etc/mdadm.conf".text = mdadm_conf.text;
 
