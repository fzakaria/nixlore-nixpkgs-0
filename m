From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/61] nixos/users-groups: initrd.systemd.enable -> initrd.enable
Date: Mon, 12 Oct 2026 01:06:03 +0000
Message-ID: <573038.patch.1673df4a17ce@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/1673df4a17ce9b95a4b32e4b15b8217604938b2b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 50e36dd0ebdd..c1eeb8c74c87 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -980,8 +980,7 @@ in
         "/etc/profiles/per-user/$USER"
       ];
 
-      # systemd initrd
-      boot.initrd.systemd = lib.mkIf config.boot.initrd.systemd.enable {
+      boot.initrd.systemd = lib.mkIf config.boot.initrd.enable {
         contents = {
           "/etc/passwd".text = ''
             ${lib.concatStringsSep "\n" (
@@ -1117,7 +1116,7 @@ in
       ]
       ++ flip mapAttrsToList config.boot.initrd.systemd.users (
         name: user: {
-          assertion = config.boot.initrd.systemd.enable -> (baseNameOf user.shell != "cryptsetup-askpass");
+          assertion = config.boot.initrd.enable -> (baseNameOf user.shell != "cryptsetup-askpass");
           message = ''
             cryptsetup-askpass is not available in systemd stage 1. Please remove it from: boot.initrd.systemd.users.${name}.shell
 
