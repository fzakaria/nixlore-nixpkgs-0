From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lumafly: register scarab:// URL handler
Date: Sat, 28 Nov 2026 19:11:26 +0000
Message-ID: <594677.patch.f757c4e2a4e9@nixpkgs.nixlore.dev>
In-Reply-To: <594677@nixpkgs.nixlore.dev>
References: <594677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594677/commits/f757c4e2a4e90047c4fd13e1d3068b43f3179f94
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumafly/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
index d282f26257ad..e82a64d959f1 100644
--- a/pkgs/by-name/lu/lumafly/package.nix
+++ b/pkgs/by-name/lu/lumafly/package.nix
@@ -88,11 +88,12 @@ buildDotnetModule (finalAttrs: {
     (makeDesktopItem {
       desktopName = "Lumafly";
       name = "lumafly";
-      exec = "Lumafly";
+      exec = "Lumafly %U";
       icon = "lumafly";
       comment = "Cross platform mod manager for Hollow Knight written in Avalonia";
       type = "Application";
       categories = [ "Game" ];
+      mimeTypes = [ "x-scheme-handler/scarab" ];
     })
   ];
 
