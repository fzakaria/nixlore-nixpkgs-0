From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: add systemd to sshd-vsock@ ExecSearchPath
Date: Tue, 10 Nov 2026 23:25:13 +0000
Message-ID: <586462.patch.d5a9e80913e3@nixpkgs.nixlore.dev>
In-Reply-To: <586462@nixpkgs.nixlore.dev>
References: <586462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586462/commits/d5a9e80913e3f988ed9d0fdf3f739956b9c40f4f
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sshd-vsock@ tried to run systemd-tmpfiles but it failed as we set the
ExecSearchPath to the openssh bin dir only. Adding the systemd bin dir
to the search path fixes this.

> sshd-vsock@0-1-1802582342:22-2:3928781882.service: Failed at step EXEC spawning systemd-tmpfiles: No such file or directory

Noticed because nixosTests.systemd-machinectl was failing.
---
 nixos/modules/system/boot/systemd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 5ff5b16a2cf2..19fed2de1af6 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -941,7 +941,10 @@ in
     # https://github.com/systemd/systemd/blob/v259.3/src/vmspawn/vmspawn.c#L2662
     # this service is used, for example, when NixOS is started via systemd-vmspawn
     systemd.services."sshd-vsock@" = mkIf config.services.openssh.enable {
-      serviceConfig.ExecSearchPath = "${config.services.openssh.package}/bin";
+      serviceConfig.ExecSearchPath = lib.makeBinPath [
+        config.services.openssh.package
+        cfg.package
+      ];
       overrideStrategy = "asDropin";
     };
 
