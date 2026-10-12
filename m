From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/61] nixos/nixos-init: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:47 +0000
Message-ID: <573038.patch.16e6c1be8eb6@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/16e6c1be8eb6393c608eb8cf7640d031655eefb2
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/nixos-init.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 1ab2e546d40a..2ca9949eceba 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -42,10 +42,6 @@ in
     }
     (lib.mkIf cfg.enable {
       assertions = [
-        {
-          assertion = config.boot.initrd.systemd.enable;
-          message = "nixos-init can only be used with boot.initrd.systemd.enable";
-        }
         {
           assertion = config.system.etc.overlay.enable;
           message = "nixos-init can only be used with system.etc.overlay.enable";
