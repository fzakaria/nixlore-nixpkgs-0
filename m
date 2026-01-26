From: "Andy Zhang" <1329212+zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: fix broken sed for auto_update_disabled
Date: Mon, 26 Jan 2026 22:14:51 +0000
Message-ID: <484180.patch.2c7b1068b3b2@nixpkgs.nixlore.dev>
In-Reply-To: <484180@nixpkgs.nixlore.dev>
References: <484180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484180/commits/2c7b1068b3b29dfe100ed5b17cae4554f56c0512
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index e9ca8fc99436..cd0c7fcdaba1 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -23,7 +23,7 @@ let
       echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
 
       # disable auto update
-      sed -i 's/[^=]*\.auto_update_disabled/true/' $out/resources/app/build/main/main-entry-*.mjs
+      sed -i 's/auto_update_disabled:[^,}]*/auto_update_disabled:true/g' $out/resources/app/build/main/main-entry-*.mjs
 
       # prevent updates
       sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $out/resources/app/build/main/main-entry-*.mjs
