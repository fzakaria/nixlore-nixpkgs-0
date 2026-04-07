From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] nixos/initrd: fall back to distroId for config.networking.hostName read
Date: Tue, 07 Apr 2026 21:43:39 +0000
Message-ID: <507740.patch.031d1806cccb@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/031d1806cccb85b9d19eda71b4615e4dae0d369e
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.networking.hostName is defined in tasks/network-interfaces.nix.
Guard the read in /etc/hostname generation so initrd.nix works
without network-interfaces.nix loaded — e.g. for systems that run
without any networking stack. Fall back to system.nixos.distroId,
matching misc/version.nix's DEFAULT_HOSTNAME in /etc/os-release.
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index debb6397bffa..a9bae8727fd7 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -589,7 +589,7 @@ in
         "/etc/initrd-release".source = config.boot.initrd.osRelease;
 
         # For systemd-journald's _HOSTNAME field; needs to be set early, cannot be backfilled.
-        "/etc/hostname".text = config.networking.hostName;
+        "/etc/hostname".text = config.networking.hostName or config.system.nixos.distroId;
 
       }
       // optionalAttrs (config.environment.etc ? "modprobe.d/nixos.conf") {
