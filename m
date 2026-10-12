From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/61] nixos/etc-activation: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:50 +0000
Message-ID: <573038.patch.d6d05e3327cb@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/d6d05e3327cbf085b15821f7794613e45fbe7911
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/etc-activation.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 6cff22a1c0c6..0674cb2e9c0c 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -21,10 +21,6 @@
     (lib.mkIf config.system.etc.overlay.enable {
 
       assertions = [
-        {
-          assertion = config.boot.initrd.systemd.enable;
-          message = "`system.etc.overlay.enable` requires `boot.initrd.systemd.enable`";
-        }
         {
           assertion =
             (!config.system.etc.overlay.mutable)
