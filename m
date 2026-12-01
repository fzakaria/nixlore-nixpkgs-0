From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: set StartupWMClass
Date: Tue, 01 Dec 2026 06:36:27 +0000
Message-ID: <595969.patch.6a9fef57903a@nixpkgs.nixlore.dev>
In-Reply-To: <595969@nixpkgs.nixlore.dev>
References: <595969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595969/commits/6a9fef57903a1ac6ce4c2ce3e18888df14f7deb9
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Electron app sets desktopName to com.nextcloud.talk.desktop in package.json and reports wmclass/app_id as com.nextcloud.talk on Wayland. Adding startupWMClass = "com.nextcloud.talk" to the desktop item allows GNOME and other desktop environments to match the running window to nextcloud-talk-desktop.desktop and display its icon.
---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 23ed767ee8fc..ca529e21de17 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -128,6 +128,7 @@ let
         exec = finalAttrs.meta.mainProgram;
         icon = "nextcloud-talk-desktop";
         categories = [ "Chat" ];
+        startupWMClass = "com.nextcloud.talk";
       })
     ];
 
