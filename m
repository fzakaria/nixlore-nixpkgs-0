From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: 5.12.9 -> 5.14.2
Date: Fri, 29 Aug 2025 13:39:13 +0000
Message-ID: <438263.patch.b89737686c28@nixpkgs.nixlore.dev>
In-Reply-To: <438263@nixpkgs.nixlore.dev>
References: <438263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438263/commits/b89737686c28da7488c54b3da0d8d6d78e35beef
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallutils/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index 5bfe3bee7fd7..5328e6fb53ea 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -12,15 +12,15 @@
   xbitmaps,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "wallutils";
-  version = "5.12.9";
+  version = "5.14.2";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "wallutils";
-    rev = version;
-    hash = "sha256-kayzaNOV2xTjbMeGUJ1jMLGxcVZzYkMLr6qWlAupPKM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mcleLQIBG8L5cpA4QYZpDsBdZbJlyDx7XXwDtAV4sjU=";
   };
 
   vendorHash = null;
@@ -68,10 +68,10 @@ buildGoModule rec {
 
   meta = {
     description = "Utilities for handling monitors, resolutions, and (timed) wallpapers";
-    inherit (src.meta) homepage;
+    inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.bsd3;
     maintainers = [ ];
     inherit (wayland.meta) platforms;
     badPlatforms = lib.platforms.darwin;
   };
-}
+})
