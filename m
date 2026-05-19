From: "Sean Collins" <sean@sunlitmoon.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ydotool: use hardware.uinput.enable instead of boot.kernelModules
Date: Tue, 19 May 2026 20:35:02 +0000
Message-ID: <522053.patch.6a6bd4202a47@nixpkgs.nixlore.dev>
In-Reply-To: <522053@nixpkgs.nixlore.dev>
References: <522053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522053/commits/6a6bd4202a47ed55e23b7c027f69450d5b9fe763
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @bokicoder's review on #522053, hardware.uinput.enable is the
canonical nixpkgs idiom for modules whose service opens /dev/uinput
under ProtectKernelModules=true. The hardware.uinput module is a
strict superset of the previous one-liner: it sets the same
boot.kernelModules entry, creates the uinput group, and adds the
static_node=uinput udev rule for early device-node availability.
Other consumers of /dev/uinput in nixpkgs (keyd, kanata, kmonad,
xppen, weylus, evremap, sunshine, crossmacro) already route through
this module.

Verified locally with nix-instantiate --eval against a synthetic
NixOS config carrying only programs.ydotool.enable = true. Pre-change
HEAD evaluates with kernelModules containing "uinput" but no uinput
group and no static_node udev rule; post-change adds both while
preserving kernelModules and the ydotool group. Strict-superset
property holds with no observed regression.

Signed-off-by: Sean Collins <sean@sunlitmoon.online>
Assisted-by: claude-opus-4-7
---
 nixos/modules/programs/ydotool.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index 616d5303f86c..75e2174b8d6e 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -33,11 +33,7 @@ in
     lib.mkIf cfg.enable {
       users.groups."${config.programs.ydotool.group}" = { };
 
-      # ydotoold opens /dev/uinput at startup but has ProtectKernelModules=true,
-      # so it cannot autoload the uinput module itself. Load it at boot so the
-      # device node exists when the service starts. Same pattern as
-      # hardware.steam-hardware (#70499).
-      boot.kernelModules = [ "uinput" ];
+      hardware.uinput.enable = true;
 
       systemd.services.ydotoold = {
         description = "ydotoold - backend for ydotool";
