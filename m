From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stats: fix crash when opening settings
Date: Fri, 04 Dec 2026 10:09:10 +0000
Message-ID: <597448.patch.99b65cab4f9c@nixpkgs.nixlore.dev>
In-Reply-To: <597448@nixpkgs.nixlore.dev>
References: <597448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597448/commits/99b65cab4f9c86377a9a5a9ee4f1f7ab92cba868
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index ef007ec81ac6..254d5510d36f 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -45,8 +45,7 @@ let
     toPlist {
       CFBundleDevelopmentRegion = "en";
       CFBundleExecutable = "Stats";
-      CFBundleIconFile = "AppIcon";
-      CFBundleIconName = "AppIcon";
+      CFBundleIconFile = "Stats.icns";
       CFBundleIdentifier = "eu.exelban.Stats";
       CFBundleInfoDictionaryVersion = "6.0";
       CFBundleName = "Stats";
@@ -298,12 +297,23 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s|</dict>|<key>CFBundleVersion</key><string>$bundleVersion</string></dict>|" \
       "$app/Contents/Info.plist"
 
+    # Both actool invocations produce Assets.car, so compile the icon
+    # separately and install only the generated .icns file.
+    mkdir -p "$buildDir/icon"
+    actool \
+      --compile "$buildDir/icon" \
+      --platform macosx \
+      --minimum-deployment-target 14.0 \
+      --app-icon Stats \
+      --output-partial-info-plist /dev/null \
+      "Stats/Supporting Files/Stats.icon"
+    cp "$buildDir/icon/Stats.icns" "$app/Contents/Resources/"
+
     # Compile asset catalogs
     actool \
       --compile "$app/Contents/Resources" \
       --platform macosx \
       --minimum-deployment-target 14.0 \
-      --app-icon AppIcon \
       --output-partial-info-plist /dev/null \
       "Stats/Supporting Files/Assets.xcassets"
 
