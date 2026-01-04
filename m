From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgs/shoko-webui: fix to only use stable versions
Date: Sun, 04 Jan 2026 18:33:07 +0000
Message-ID: <476922.patch.844cf2933ea7@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922/commits/844cf2933ea789dc2522a5c5ef6523c92fb1bd51
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shoko-webui/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shoko-webui/package.nix b/pkgs/by-name/sh/shoko-webui/package.nix
index 26e0af127caa..e429a3d59682 100644
--- a/pkgs/by-name/sh/shoko-webui/package.nix
+++ b/pkgs/by-name/sh/shoko-webui/package.nix
@@ -49,7 +49,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateSript = nix-update-script { };
+  passthru.updateSript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      ''v([0-9]+\.[0-9]+\.[0-9]+).*''
+    ];
+  };
 
   meta = {
     homepage = "https://github.com/ShokoAnime/Shoko-WebUI";
