From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/netbird: restart the client when its config.d changes
Date: Sun, 22 Nov 2026 12:53:15 +0000
Message-ID: <591723.patch.f2d4adef112b@nixpkgs.nixlore.dev>
In-Reply-To: <591723@nixpkgs.nixlore.dev>
References: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723/commits/f2d4adef112b1bfdc1586e6d6be7ee137d4fe7ad
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/netbird.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
index 3e92c06d9150..9d165c3c6302 100644
--- a/nixos/modules/services/networking/netbird.nix
+++ b/nixos/modules/services/networking/netbird.nix
@@ -589,6 +589,11 @@ in
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
 
+          # config.d is merged into config.json in preStart only
+          restartTriggers = [
+            config.environment.etc."${client.dir.baseName}/config.d/50-nixos.json".source
+          ];
+
           path = [ pkgs.shadow ] ++ optionals (!config.services.resolved.enable) [ pkgs.openresolv ];
 
           serviceConfig = {
