From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dux-greeter: fix shellcheck errors in greetd preStart
Date: Thu, 26 Nov 2026 15:48:34 +0000
Message-ID: <593698.patch.532774a20afa@nixpkgs.nixlore.dev>
In-Reply-To: <593698@nixpkgs.nixlore.dev>
References: <593698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593698/commits/532774a20afa9fd7063c26e29dea3f70f0caa688
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Hydrogen Medium)
---
 .../modules/services/display-managers/dux-greeter.nix  | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/display-managers/dux-greeter.nix b/nixos/modules/services/display-managers/dux-greeter.nix
index 82013ca12ec1..bf0d4dc2fb16 100644
--- a/nixos/modules/services/display-managers/dux-greeter.nix
+++ b/nixos/modules/services/display-managers/dux-greeter.nix
@@ -325,7 +325,8 @@ in
 
         if [ -f session.json ]; then
             copy_wallpaper() {
-                local path=$(${jq} -r ".$1 // empty" session.json)
+                local path
+                path=$(${jq} -r ".$1 // empty" session.json)
                 if [ -f "$path" ]; then
                     cp "$path" "$2"
                     ${jq} ".$1 = \"${cacheDir}/$2\"" session.json > session.tmp
@@ -334,8 +335,9 @@ in
             }
 
             copy_monitor_wallpapers() {
-                ${jq} -r ".$1 // {} | to_entries[] | .key + \":\" + .value" session.json 2>/dev/null | while IFS=: read monitor path; do
-                    local dest="$2-$(echo "$monitor" | tr -c '[:alnum:]' '-')"
+                ${jq} -r ".$1 // {} | to_entries[] | .key + \":\" + .value" session.json 2>/dev/null | while IFS=: read -r monitor path; do
+                    local dest
+                    dest="$2-$(echo "$monitor" | tr -c '[:alnum:]' '-')"
                     if [ -f "$path" ]; then
                         cp "$path" "$dest"
                         ${jq} --arg m "$monitor" --arg p "${cacheDir}/$dest" ".$1[\$m] = \$p" session.json > session.tmp
@@ -362,7 +364,7 @@ in
         fi
 
         mv dms-colors.json colors.json || :
-        chown dms-greeter:dms-greeter * || :
+        chown dms-greeter:dms-greeter ./* || :
       '';
 
     services.displayManager.dux-greeter.configFiles = lib.mkIf (
