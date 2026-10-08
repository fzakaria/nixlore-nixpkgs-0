From: "Adrian Castillo" <adr.cas97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lycheeslicer: 7.6.6 -> 8.0.0
Date: Thu, 08 Oct 2026 16:40:43 +0000
Message-ID: <571796.patch.72dea4b1541e@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796/commits/72dea4b1541e2cbf8dc514c556ec0cb71fe56ed9
X-GitHub-Login: hishpeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream rewrote the engine for 8.0 (new native Vulkan-based renderer
+ CEF, replacing the old shell), and moved the release asset to a
GLIBC-tagged filename. Verified it builds with the existing extraPkgs
and launches correctly (Vulkan device init, GLFW window, all CEF web
views load) with no changes needed to extraPkgs.

Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/ly/lycheeslicer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 4e1ffac76ba4..cc0951aa0b18 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -9,11 +9,11 @@
 }:
 let
   pname = "lycheeslicer";
-  version = "7.6.6";
+  version = "8.0.0";
 
   src = fetchurl {
-    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
-    hash = "sha256-eDMhA8fCD++BYK58t4/2XUlzrhcwtbAuOzRsThQAiVs=";
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}-x86_64.GLIBC-235.AppImage";
+    hash = "sha256-0QXGT5JSEo3QpoIyYyA1f1uU837wJESTfxu7ToXVDnk=";
   };
 
   desktopItem = makeDesktopItem {
