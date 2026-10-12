From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/61] nixos/udev: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:23 +0000
Message-ID: <573038.patch.e2dfc8aaa57f@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/e2dfc8aaa57fc125d2565297104e4b39d72da00d
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 2802382170c4..65663997f590 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -444,14 +444,6 @@ in
 
     boot.kernelParams = lib.mkIf (!config.networking.usePredictableInterfaceNames) [ "net.ifnames=0" ];
 
-    boot.initrd.extraUdevRulesCommands =
-      lib.mkIf (!config.boot.initrd.systemd.enable && config.boot.initrd.services.udev.rules != "")
-        ''
-          cat <<'EOF' > $out/99-local.rules
-          ${config.boot.initrd.services.udev.rules}
-          EOF
-        '';
-
     boot.initrd.services.udev.rules = nixosInitrdRules;
 
     boot.initrd.systemd.additionalUpstreamUnits = [
