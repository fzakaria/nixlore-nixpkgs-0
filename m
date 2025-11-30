From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pulseaudio add tcp.openFirewall option
Date: Sun, 30 Nov 2025 08:21:40 +0000
Message-ID: <466504.patch.1c77ea5916d4@nixpkgs.nixlore.dev>
In-Reply-To: <466504@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504/commits/1c77ea5916d409d92131ed82b0e202f1a3fe75a5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by discussion at #34852
---
 nixos/modules/services/audio/pulseaudio.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
index 8bba4ebd008c..8f1bfb98cd08 100644
--- a/nixos/modules/services/audio/pulseaudio.nix
+++ b/nixos/modules/services/audio/pulseaudio.nix
@@ -206,6 +206,7 @@ in
       # TODO: enable by default?
       tcp = {
         enable = lib.mkEnableOption "tcp streaming support";
+        openFirewall = lib.mkEnableOption "Open firewall for the specified port";
 
         port = lib.mkOption {
           type = lib.types.nullOr lib.types.port;
@@ -239,6 +240,12 @@ in
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
+        assertions = [
+          {
+            assertion = cfg.tcp.openFirewall -> (!isNull cfg.tcp.port);
+            message = "If you wish to open the firewall for the Pulseaudio's tcp.port, set the port explicitly";
+          }
+        ];
         environment.etc."pulse/client.conf".source = clientConf;
 
         environment.systemPackages = [ overriddenPackage ];
@@ -293,6 +300,9 @@ in
         services.avahi.publish.enable = true;
         services.avahi.publish.userServices = true;
       })
+      (lib.mkIf cfg.tcp.openFirewall {
+        networking.firewall.allowedTCPPorts = [ cfg.tcp.port ];
+      })
 
       (lib.mkIf (!cfg.systemWide) {
         environment.etc = {
