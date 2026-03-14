From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: 2.25.22.79 -> 26.8.76
Date: Sat, 14 Mar 2026 03:14:03 +0000
Message-ID: <499740.patch.8c4b1cce3de3@nixpkgs.nixlore.dev>
In-Reply-To: <499740@nixpkgs.nixlore.dev>
References: <499740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499740/commits/8c4b1cce3de3cd501da335c8e09c8e5a1a23f49e
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously pinned macOS download no longer resolves and the package no
longer builds.

Update the package to the current upstream release, switch the fetch URL to
the current versioned archive format, and read the visible version from the
Sparkle feed in the update script.

Release notes are not published separately; upstream download and feed:
https://www.whatsapp.com/download
https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release
---
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index 505ccdc3d044..a4dbef6aa3c4 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "whatsapp-for-mac";
-  version = "2.25.22.79";
+  version = "26.8.76";
 
   src = fetchzip {
     extension = "zip";
     name = "WhatsApp.app";
-    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=${finalAttrs.version}&extension=zip&configuration=Release&branch=relbranch";
-    hash = "sha256-LYjPMiXLD1U5ZNt/acBagrV2RS7U/OGMJ06mUFBluSQ=";
+    url = "https://web.whatsapp.com/desktop/mac_native/release/?version=2.${finalAttrs.version}&extension=zip&configuration=Release&branch=relbranch&is_buck=true";
+    hash = "sha256-YPx3VpGYyCNfneaISHAezTY+wx79paCy88t0APE1EGc=";
   };
 
   dontConfigure = true;
@@ -41,8 +41,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
-      url=$(curl --silent "https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release")
-      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
+      feed_url="https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release"
+      version=$(curl --silent "$feed_url" | xmlstarlet sel -N sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle" -t -v "//sparkle:shortVersionString")
       update-source-version whatsapp-for-mac "$version" --file=./pkgs/by-name/wh/whatsapp-for-mac/package.nix
     '';
   });
