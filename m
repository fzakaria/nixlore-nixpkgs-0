From: =?utf-8?q?Robin_Angel=C3=A9?= <rob.angele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clamav: format warning
Date: Fri, 26 Jun 2026 05:36:10 +0000
Message-ID: <535489.patch.e51815d8e7e9@nixpkgs.nixlore.dev>
In-Reply-To: <535489@nixpkgs.nixlore.dev>
References: <535489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535489/commits/e51815d8e7e97e30665d8b20a47a9fdd573293dc
X-GitHub-Login: RobinAngele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/clamav.nix | 27 +++++++++++-----------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index ef3072485a2c..b614de4cea1a 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -211,19 +211,20 @@ in
       }
     ];
 
-    warnings = lib.optional (
-      cfg.daemon.enable && (cfg.daemon.settings ? TCPSocket || cfg.daemon.settings ? TCPAddr)
-    ) ''
-      services.clamav.daemon: `TCPSocket`/`TCPAddr` in `settings` have no effect.
-      clamd is started via systemd socket activation (the clamav-daemon.socket unit
-      passes it only the LocalSocket), and a socket-activated clamd uses only the file
-      descriptors it receives, ignoring the LocalSocket/TCPSocket/TCPAddr directives in
-      clamd.conf -- so clamd never listens on the configured TCP port. Connect via the
-      unix socket (services.clamav.daemon.settings.LocalSocket), or expose TCP by adding
-      it to the socket unit, e.g.
-        systemd.sockets.clamav-daemon.listenStreams = [ "127.0.0.1:3310" ];
-      (as Debian's packaging does). See https://bugs.debian.org/771911
-    '';
+    warnings =
+      lib.optional
+        (cfg.daemon.enable && (cfg.daemon.settings ? TCPSocket || cfg.daemon.settings ? TCPAddr))
+        ''
+          services.clamav.daemon: `TCPSocket`/`TCPAddr` in `settings` have no effect.
+          clamd is started via systemd socket activation (the clamav-daemon.socket unit
+          passes it only the LocalSocket), and a socket-activated clamd uses only the file
+          descriptors it receives, ignoring the LocalSocket/TCPSocket/TCPAddr directives in
+          clamd.conf -- so clamd never listens on the configured TCP port. Connect via the
+          unix socket (services.clamav.daemon.settings.LocalSocket), or expose TCP by adding
+          it to the socket unit, e.g.
+            systemd.sockets.clamav-daemon.listenStreams = [ "127.0.0.1:3310" ];
+          (as Debian's packaging does). See https://bugs.debian.org/771911
+        '';
 
     environment.systemPackages = [ cfg.package ];
 
