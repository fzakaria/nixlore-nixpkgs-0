From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] nixos/unl0kr: Drop systemd stage 1 assertion
Date: Mon, 19 Oct 2026 04:21:54 +0000
Message-ID: <575840.patch.ec13bf9735b9@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/ec13bf9735b932d3c76aa6d1f50d32d87239b6d1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/unl0kr.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
index 44a0b38b4769..173a24c82fb3 100644
--- a/nixos/modules/system/boot/unl0kr.nix
+++ b/nixos/modules/system/boot/unl0kr.nix
@@ -47,13 +47,6 @@ in
 
   config = lib.mkIf cfg.enable {
     meta.maintainers = with lib.maintainers; [ hustlerone ];
-    assertions = [
-      {
-        assertion = cfg.enable -> config.boot.initrd.systemd.enable;
-        message = "boot.initrd.unl0kr is only supported with boot.initrd.systemd.";
-      }
-    ];
-
     warnings = lib.mkMerge [
       (lib.mkIf (config.hardware.amdgpu.initrd.enable) [
         "Use early video loading at your risk. It's not guaranteed to work with unl0kr."
