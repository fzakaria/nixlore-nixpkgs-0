From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] nixos/systemd: use 'or false' for services.openssh reads
Date: Tue, 07 Apr 2026 18:19:54 +0000
Message-ID: <507676.patch.07ffda82f454@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/07ffda82f454fb94eaccd616764d8b7dd0414e26
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd.nix reads services.openssh.{enable,package} for
systemd-ssh-generator PATH, defined in services/networking/ssh/sshd.nix.
---
 nixos/modules/system/boot/systemd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 3020e9d62199..1c33d9143e5e 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -741,7 +741,7 @@ in
         config.system.fsPackages
         ++ [ cfg.package.util-linux ]
         # systemd-ssh-generator needs sshd in PATH
-        ++ lib.optional config.services.openssh.enable config.services.openssh.package
+        ++ lib.optional (config.services.openssh.enable or false) config.services.openssh.package
       );
       LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
       TZDIR = "/etc/zoneinfo";
@@ -899,7 +899,7 @@ in
     # the systemd vmspawn credential dropin executes sshd and expects ExecSearchPath to be set, see:
     # https://github.com/systemd/systemd/blob/v259.3/src/vmspawn/vmspawn.c#L2662
     # this service is used, for example, when NixOS is started via systemd-vmspawn
-    systemd.services."sshd-vsock@" = mkIf config.services.openssh.enable {
+    systemd.services."sshd-vsock@" = mkIf (config.services.openssh.enable or false) {
       serviceConfig.ExecSearchPath = "${config.services.openssh.package}/bin";
       overrideStrategy = "asDropin";
     };
@@ -907,7 +907,7 @@ in
     # Fix paths in sshd-vsock.socket
     # https://github.com/systemd/systemd/blob/v259.3/src/ssh-generator/ssh-generator.c#L239
     # this socket is used, for example, when NixOS is started via systemd-vmspawn
-    systemd.sockets.sshd-vsock = mkIf config.services.openssh.enable {
+    systemd.sockets.sshd-vsock = mkIf (config.services.openssh.enable or false) {
       overrideStrategy = "asDropin";
       socketConfig.ExecStartPost = [
         ""
