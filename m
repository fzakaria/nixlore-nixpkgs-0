From: =?utf-8?q?Robin_Angel=C3=A9?= <rob.angele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/clamav: warn about ineffective TCP settings
Date: Fri, 26 Jun 2026 05:36:09 +0000
Message-ID: <535489.patch.ed9530babb61@nixpkgs.nixlore.dev>
In-Reply-To: <535489@nixpkgs.nixlore.dev>
References: <535489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535489/commits/ed9530babb61c82157212d7ecb56ab04c2551cd6
X-GitHub-Login: RobinAngele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/clamav.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index a844c4e78db3..ef3072485a2c 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -211,6 +211,20 @@ in
       }
     ];
 
+    warnings = lib.optional (
+      cfg.daemon.enable && (cfg.daemon.settings ? TCPSocket || cfg.daemon.settings ? TCPAddr)
+    ) ''
+      services.clamav.daemon: `TCPSocket`/`TCPAddr` in `settings` have no effect.
+      clamd is started via systemd socket activation (the clamav-daemon.socket unit
+      passes it only the LocalSocket), and a socket-activated clamd uses only the file
+      descriptors it receives, ignoring the LocalSocket/TCPSocket/TCPAddr directives in
+      clamd.conf -- so clamd never listens on the configured TCP port. Connect via the
+      unix socket (services.clamav.daemon.settings.LocalSocket), or expose TCP by adding
+      it to the socket unit, e.g.
+        systemd.sockets.clamav-daemon.listenStreams = [ "127.0.0.1:3310" ];
+      (as Debian's packaging does). See https://bugs.debian.org/771911
+    '';
+
     environment.systemPackages = [ cfg.package ];
 
     users.users.${clamavUser} = {
