From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/moonshine: add missing firewall port opening for web ui, use settings for streaming port
Date: Wed, 09 Dec 2026 17:08:51 +0000
Message-ID: <599932.patch.c8e81f28bcfd@nixpkgs.nixlore.dev>
In-Reply-To: <599932@nixpkgs.nixlore.dev>
References: <599932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599932/commits/c8e81f28bcfdd9b185a99667141082f700e7140d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/moonshine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index b1d2e53d7650..c90630b9ebd1 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -141,13 +141,14 @@ in
 
     networking.firewall.interfaces = lib.genAttrs cfg.firewallInterfaces (_: {
       allowedTCPPorts = [
+        (cfg.settings.ui.port or 47990) # web ui
         (cfg.settings.webserver.port_https or 47984)
         (cfg.settings.webserver.port or 47989)
         (cfg.settings.stream.port or 48010)
       ];
       allowedUDPPorts = [
         5353 # moonshine has an embedded mDNS responder that does not conflict with avahi
-        47990 # browser streaming
+        (cfg.settings.ui.port or 47990) # browser streaming
         (cfg.settings.stream.video.port or 47998)
         (cfg.settings.stream.control.port or 47999)
         (cfg.settings.stream.audio.port or 48000)
