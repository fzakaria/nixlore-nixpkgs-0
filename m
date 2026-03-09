From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bukubrow: use structuredAttrs instead of passAsFile
Date: Mon, 09 Mar 2026 15:27:20 +0000
Message-ID: <498266.patch.d3dd4a1adc71@nixpkgs.nixlore.dev>
In-Reply-To: <498266@nixpkgs.nixlore.dev>
References: <498266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498266/commits/d3dd4a1adc71ffa4b064c584908c8e227a67fd96
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also avoid using substituteAll.
Together these changes make the derivation compatible with __structuredAttrs.
---
 pkgs/by-name/bu/bukubrow/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/bukubrow/package.nix b/pkgs/by-name/bu/bukubrow/package.nix
index 098cebca5692..c198adcbb755 100644
--- a/pkgs/by-name/bu/bukubrow/package.nix
+++ b/pkgs/by-name/bu/bukubrow/package.nix
@@ -29,10 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ sqlite ];
 
-  passAsFile = [
-    "firefoxManifest"
-    "chromeManifest"
-  ];
   firefoxManifest = builtins.toJSON (
     manifest
     // {
@@ -46,14 +42,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     }
   );
   postBuild = ''
-    substituteAll $firefoxManifestPath firefox.json
-    substituteAll $chromeManifestPath chrome.json
+    printf "%s" "$firefoxManifest" > firefox.json
+    substituteInPlace firefox.json \
+      --replace-fail "@out@" "$out"
+    printf "%s" "$chromeManifest" > chrome.json
+    substituteInPlace chrome.json \
+      --replace-fail "@out@" "$out"
   '';
   postInstall = ''
     install -Dm0644 firefox.json $out/lib/mozilla/native-messaging-hosts/com.samhh.bukubrow.json
     install -Dm0644 chrome.json $out/etc/chromium/native-messaging-hosts/com.samhh.bukubrow.json
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "WebExtension for Buku, a command-line bookmark manager";
     homepage = "https://github.com/SamHH/bukubrow-host";
