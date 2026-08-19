From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] airgorah: add gappsWrapperArgs
Date: Wed, 19 Aug 2026 08:28:39 +0000
Message-ID: <554224.patch.be2f51fcf415@nixpkgs.nixlore.dev>
In-Reply-To: <554224@nixpkgs.nixlore.dev>
References: <554224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554224/commits/be2f51fcf4158b52bce2412c8a9d7e976aa690c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airgorah/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
index 2be52b319619..c47180aef6be 100644
--- a/pkgs/by-name/ai/airgorah/package.nix
+++ b/pkgs/by-name/ai/airgorah/package.nix
@@ -1,15 +1,19 @@
 {
-  rustPlatform,
   lib,
+  aircrack-ng,
+  copyDesktopItems,
   fetchFromGitHub,
-  pkg-config,
-  glib,
-  pango,
   gdk-pixbuf,
+  glib,
   graphene,
   gtk4,
-  copyDesktopItems,
+  iw,
+  macchanger,
   makeDesktopItem,
+  pango,
+  pkg-config,
+  rustPlatform,
+  wireshark-cli,
   wrapGAppsHook4,
 }:
 
@@ -44,6 +48,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 crates/gui/icons/app_icon.png $out/share/icons/airgorah.png
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : ${
+      lib.makeBinPath [
+        iw
+        aircrack-ng
+        wireshark-cli
+        macchanger
+      ]
+    })
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "airgorah";
