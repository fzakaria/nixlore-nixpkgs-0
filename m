From: "Tayou" <git@tayou.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrcx: fix URI scheme
Date: Sun, 15 Mar 2026 07:18:33 +0000
Message-ID: <500010.patch.d2d9f8f55152@nixpkgs.nixlore.dev>
In-Reply-To: <500010@nixpkgs.nixlore.dev>
References: <500010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500010/commits/d2d9f8f551521653ce9d9abd2e19fe82c8431f3f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when VRCX is called with the vrcx:// URI scheme, it needs this %u or %U to pass the url along

(cherry picked from commit 3502e198593ef6f6cc536d831fab0380073ea490)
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
