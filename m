From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pulseaudio: allow to control tcp.port
Date: Sun, 30 Nov 2025 08:21:39 +0000
Message-ID: <466504.patch.75ad530654c4@nixpkgs.nixlore.dev>
In-Reply-To: <466504@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504/commits/75ad530654c4bacd4095b739809afe6f5c124bff
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/pulseaudio.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
index b4ef09f49760..8bba4ebd008c 100644
--- a/nixos/modules/services/audio/pulseaudio.nix
+++ b/nixos/modules/services/audio/pulseaudio.nix
@@ -36,6 +36,7 @@ let
           a = cfg.tcp.anonymousClients.allowedIpRanges;
         in
         lib.optional (a != [ ]) ''auth-ip-acl=${lib.concatStringsSep ";" a}'';
+      port = lib.optional (!(isNull cfg.tcp.port)) "port=${toString cfg.tcp.port}";
     in
     pkgs.writeTextFile {
       name = "default.pa";
@@ -44,7 +45,7 @@ let
         ${addModuleIf cfg.zeroconf.publish.enable "module-zeroconf-publish"}
         ${addModuleIf cfg.zeroconf.discovery.enable "module-zeroconf-discover"}
         ${addModuleIf cfg.tcp.enable (
-          lib.concatStringsSep " " ([ "module-native-protocol-tcp" ] ++ allAnon ++ ipAnon)
+          lib.concatStringsSep " " ([ "module-native-protocol-tcp" ] ++ allAnon ++ ipAnon ++ port)
         )}
         ${addModuleIf config.services.jack.jackd.enable "module-jack-sink"}
         ${addModuleIf config.services.jack.jackd.enable "module-jack-source"}
@@ -206,6 +207,18 @@ in
       tcp = {
         enable = lib.mkEnableOption "tcp streaming support";
 
+        port = lib.mkOption {
+          type = lib.types.nullOr lib.types.port;
+          description = ''
+            TCP connection port. The default `null` value, means
+            pulseaudio will try to use the default 4713 port, but if it is
+            occupied, it will fallback to a random port.
+          '';
+          # Per https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/Network/#directconnection
+          example = 4713;
+          default = null;
+        };
+
         anonymousClients = {
           allowAll = lib.mkEnableOption "all anonymous clients to stream to the server";
           allowedIpRanges = lib.mkOption {
