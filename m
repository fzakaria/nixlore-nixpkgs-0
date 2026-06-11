From: "William Huebner" <wilhueb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bartender: 6.4.1 -> 6.5.2
Date: Thu, 11 Jun 2026 04:04:50 +0000
Message-ID: <530591.patch.6432e364ed85@nixpkgs.nixlore.dev>
In-Reply-To: <530591@nixpkgs.nixlore.dev>
References: <530591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530591/commits/6432e364ed85626c81b9aa918269c6b00856cedc
X-GitHub-Login: wthueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://downloads.macbartender.com/B2/updates/6-5-2/rnotes.html
---
 pkgs/by-name/ba/bartender/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bartender/package.nix b/pkgs/by-name/ba/bartender/package.nix
index 63460778435c..67a14d429c5c 100644
--- a/pkgs/by-name/ba/bartender/package.nix
+++ b/pkgs/by-name/ba/bartender/package.nix
@@ -11,13 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bartender";
-  version = "6.4.1";
+  version = "6.5.2";
 
   src = fetchzip {
-    url = "https://www.macbartender.com/B2/updates/${
+    url = "https://downloads.macbartender.com/B2/updates/${
       builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     }/Bartender%20${lib.versions.major finalAttrs.version}.zip";
-    hash = "sha256-UtLTfRhL7JTYzQXf7kyYyGZXy1TLJ0ODk1nRs2pLfQ4=";
+    hash = "sha256-b2FOhbsVCk8Ae5g/Si9RJLmgN+v5ETnxaRas3GOTb08=";
   };
 
   dontPatch = true;
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ];
     text = ''
       version_major="${lib.versions.major finalAttrs.version}"
-      url="https://www.macbartender.com/B2/updates/AppcastB$version_major.xml"
+      url="https://downloads.macbartender.com/B2/updates/AppcastB$version_major.xml"
       version=$(curl -s "$url" | xmlstarlet sel -t -v '(//item)[last()]/sparkle:shortVersionString' -n)
       update-source-version bartender "$version"
     '';
@@ -59,7 +59,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Bartender improves your workflow with quick reveal, search, custom hotkeys and triggers, and lots more.
     '';
     homepage = "https://www.macbartender.com";
-    changelog = "https://macbartender.com/B2/updates/${
+    changelog = "https://downloads.macbartender.com/B2/updates/${
       builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     }/rnotes.html";
     license = [ lib.licenses.unfree ];
