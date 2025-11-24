From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/clamav: fix TCP listening with socket activation
Date: Mon, 24 Nov 2025 15:52:07 +0000
Message-ID: <464614.patch.ab9ea1c05c9c@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614/commits/ab9ea1c05c9caa10b08232bc63de176ebed1eb2d
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/clamav.nix | 23 ++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index a844c4e78db3..f40b24df9c60 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -20,6 +20,9 @@ let
   fangfrischConfigFile = pkgs.writeText "fangfrisch.conf" ''
     ${lib.generators.toINI { } cfg.fangfrisch.settings}
   '';
+
+  tcpEnabled = cfg.daemon.settings ? TCPSocket;
+  tcpAddrs = lib.toList (cfg.daemon.settings.TCPAddr or (if tcpEnabled then [ "any" ] else [ ]));
 in
 {
   imports = [
@@ -209,6 +212,10 @@ in
         assertion = cfg.clamonacc.enable -> cfg.daemon.enable;
         message = "ClamAV on-access scanner requires ClamAV daemon to operate";
       }
+      {
+        assertion = builtins.length tcpAddrs < 2;
+        message = "ClamAV only supports at most one TCPAddr with socket activation";
+      }
     ];
 
     environment.systemPackages = [ cfg.package ];
@@ -257,12 +264,24 @@ in
       description = "ClamAV Antivirus Slice";
     };
 
-    systemd.sockets.clamav-daemon = lib.mkIf cfg.daemon.enable {
+    systemd.sockets.clamav-daemon = lib.mkIf (cfg.daemon.enable && cfg.daemon.socketActivation) {
       description = "Socket for ClamAV daemon (clamd)";
       wantedBy = [ "sockets.target" ];
       listenStreams = [
         cfg.daemon.settings.LocalSocket
-      ];
+      ]
+      ++ (builtins.map (
+        addr:
+        (
+          if addr == "any" then
+            ""
+          else if lib.hasInfix ":" addr then
+            "[${addr}]:"
+          else
+            "${addr}:"
+        )
+        + (builtins.toString cfg.daemon.settings.TCPSocket)
+      ) tcpAddrs);
       socketConfig = {
         SocketUser = clamavUser;
         SocketGroup = clamavGroup;
