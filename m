From: "Sean Collins" <173011278+SMC17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ydotool: autoload uinput kernel module
Date: Tue, 19 May 2026 20:35:01 +0000
Message-ID: <522053.patch.510da34fb4f0@nixpkgs.nixlore.dev>
In-Reply-To: <522053@nixpkgs.nixlore.dev>
References: <522053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522053/commits/510da34fb4f045211d5ef1d9a9a9ac9e520d68b9
X-GitHub-Login: SMC17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ydotoold's ExecStart opens /dev/uinput as its first action. The
service runs with ProtectKernelModules=true, so it cannot modprobe
uinput itself. On systems where uinput is not autoloaded (default
on many configurations), enabling programs.ydotool starts the
service successfully but every ExecStart fails with:

  open(/dev/uinput): No such file or directory

The fix is to load the module at boot via boot.kernelModules. Same
one-line pattern previously applied to hardware.steam-hardware in
#70499 for the identical case.

Tested locally on Arch Linux 6.x (via equivalent udev approach).
Reproducer on a hermetic NixOS VM: enable programs.ydotool without
adding uinput to boot.kernelModules, then attempt 'ydotool key';
the service is up but the device node is absent.
---
 nixos/modules/programs/ydotool.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index 61322cf3fce5..616d5303f86c 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -33,6 +33,12 @@ in
     lib.mkIf cfg.enable {
       users.groups."${config.programs.ydotool.group}" = { };
 
+      # ydotoold opens /dev/uinput at startup but has ProtectKernelModules=true,
+      # so it cannot autoload the uinput module itself. Load it at boot so the
+      # device node exists when the service starts. Same pattern as
+      # hardware.steam-hardware (#70499).
+      boot.kernelModules = [ "uinput" ];
+
       systemd.services.ydotoold = {
         description = "ydotoold - backend for ydotool";
         wantedBy = [ "multi-user.target" ];
