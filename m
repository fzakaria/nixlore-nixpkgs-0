From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.config-template-card: only update to stable versions
Date: Wed, 11 Nov 2026 09:11:41 +0000
Message-ID: <586627.patch.f8b75acc5629@nixpkgs.nixlore.dev>
In-Reply-To: <586627@nixpkgs.nixlore.dev>
References: <586627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586627/commits/f8b75acc5629975f5fc04527cf9734b607f56861
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../config-template-card/package.nix                      | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix
index 66aca822e677..b6f19f059138 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/config-template-card/package.nix
@@ -49,7 +49,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  # upstream publishes prereleases like 2.0.0-b2 which nix-update does not recognise as unstable
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
 
   meta = {
     description = "Templatable Lovelace configurations";
