From: "Tayou" <git@tayou.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcx: fix URI scheme
Date: Thu, 12 Mar 2026 12:02:19 +0000
Message-ID: <499241.patch.3502e198593e@nixpkgs.nixlore.dev>
In-Reply-To: <499241@nixpkgs.nixlore.dev>
References: <499241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499241/commits/3502e198593ef6f6cc536d831fab0380073ea490
X-GitHub-Login: TayouVR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when VRCX is called with the vrcx:// URI scheme, it needs this %u or %U to pass the url along
---
 pkgs/by-name/vr/vrcx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index ca30fd2e9d63..ff6f64bab8c2 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -79,7 +79,7 @@ buildNpmPackage (finalAttrs: {
     (makeDesktopItem {
       name = "vrcx";
       icon = "vrcx";
-      exec = "vrcx";
+      exec = "vrcx %u";
       terminal = false;
       desktopName = "VRCX";
       comment = "Friendship management tool for VRChat";
