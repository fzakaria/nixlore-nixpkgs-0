From: "zion" <ox7a696f6e@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dms-greeter: skip invalid customThemeFile in preStart
Date: Sun, 15 Mar 2026 14:30:08 +0000
Message-ID: <500091.patch.391a164758dc@nixpkgs.nixlore.dev>
In-Reply-To: <500091@nixpkgs.nixlore.dev>
References: <500091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500091/commits/391a164758dc0e5739ec6ef54a7294e6bd35592d
X-GitHub-Login: z1-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid attempting to copy a null/empty/missing customThemeFile path by validating the jq result and file existence before cp.
---
 nixos/modules/services/display-managers/dms-greeter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
index abdd6e2ddf3b..f5b464303638 100644
--- a/nixos/modules/services/display-managers/dms-greeter.nix
+++ b/nixos/modules/services/display-managers/dms-greeter.nix
@@ -290,7 +290,9 @@ in
         fi
 
         if [ -f settings.json ]; then
-            if cp "$(${jq} -r '.customThemeFile' settings.json)" custom-theme.json; then
+            theme_file="$(${jq} -r '.customThemeFile // empty' settings.json)"
+            if [ -f "$theme_file" ] && [ -r "$theme_file" ]; then
+                cp "$theme_file" custom-theme.json
                 mv settings.json settings.orig.json
                 ${jq} '.customThemeFile = "${cacheDir}/custom-theme.json"' settings.orig.json > settings.json
             fi
