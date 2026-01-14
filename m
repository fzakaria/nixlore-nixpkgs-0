From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpd-mpris: migrate to `finalAttrs`
Date: Wed, 14 Jan 2026 15:24:44 +0000
Message-ID: <480061.patch.6c658e8c35da@nixpkgs.nixlore.dev>
In-Reply-To: <480061@nixpkgs.nixlore.dev>
References: <480061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480061/commits/6c658e8c35da44e800036e6ff6425961c06e03d7
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-mpris/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-mpris/package.nix b/pkgs/by-name/mp/mpd-mpris/package.nix
index f858f12f4ff6..b1bc34480ba3 100644
--- a/pkgs/by-name/mp/mpd-mpris/package.nix
+++ b/pkgs/by-name/mp/mpd-mpris/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mpd-mpris";
   version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "natsukagami";
     repo = "mpd-mpris";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-w8OH34JW++OYLpNIHfQvc45dFyU/wVWVa+vEwWb8VqU=";
   };
 
@@ -35,4 +35,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "mpd-mpris";
   };
-}
+})
