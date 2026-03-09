From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] gaugePlugins.makeGaugePlugin: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:14 +0000
Message-ID: <498095.patch.0334c0d820c2@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/0334c0d820c24cb702672aa5d1cd5edaaaaed6b7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
index 36025ca24492..a142d0937c69 100644
--- a/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
+++ b/pkgs/by-name/ga/gauge/plugins/make-gauge-plugin.nix
@@ -63,7 +63,7 @@ stdenvNoCC.mkDerivation (
 
     passthru = {
       tests.loadPlugin = testGaugePlugins { plugins = [ finalAttrs.finalPackage ]; };
-      updateScript = writeScript "update-${finalAttrs.pname}" ''
+      updateScript = writeScript "update-gauge-plugin-${pname}" ''
         #!/usr/bin/env nix-shell
         #!nix-shell -i bash -p curl nix-prefetch yq-go
 
