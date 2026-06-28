From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] desktopToDarwinBundle: add fallback icon lookup to share/icons/[name].[extension]
Date: Sun, 28 Jun 2026 00:38:00 +0000
Message-ID: <536162.patch.7649e91bc637@nixpkgs.nixlore.dev>
In-Reply-To: <536162@nixpkgs.nixlore.dev>
References: <536162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536162/commits/7649e91bc63737a967f400fc3127311d94d34cb9
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change makes desktopToDarwinBundle compatible with the changes made in #510472 and #510521
---
 .../setup-hooks/desktop-to-darwin-bundle.sh            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
index 6790754f740a..a54baced2f03 100644
--- a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
+++ b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
@@ -136,11 +136,13 @@ convertIconTheme() {
         local -r resultdir=$(mktemp -d)
 
         local -ar candidateIcons=(
-            "${sharePath}/icons/${theme}/"*"/${iconname}.png"
-            "${sharePath}/icons/${theme}/"*"/${iconname}.xpm"
+            "${sharePath}/icons/${theme}/"*"/apps/${iconname}.png"
+            "${sharePath}/icons/${theme}/"*"/apps/${iconname}.xpm"
+            "${sharePath}/icons/${iconname}.png"
+            "${sharePath}/icons/${iconname}.xpm"
         )
 
-        local -a scalableIcon=("${sharePath}/icons/${theme}/scalable/${iconname}.svg"*)
+        local -a scalableIcon=("${sharePath}/icons/${theme}/scalable/apps/${iconname}.svg"*)
         if [[ ${#scalableIcon[@]} = 0 ]]; then
             scalableIcon=('-')
         fi
@@ -206,7 +208,7 @@ convertIconTheme() {
         echo "$resultdir"
     }
 
-    iconsdir=$(getIcons "$sharePath" "apps/${iconName}" "$theme")
+    iconsdir=$(getIcons "$sharePath" "$iconName" "$theme")
     if [[ -n "$(ls -A1 "$iconsdir")" ]]; then
         icnsutil compose --toc "$out/${iconName}.icns" "$iconsdir/"*
     else
