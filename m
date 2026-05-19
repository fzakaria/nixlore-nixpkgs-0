From: "Terry Garcia" <terry@terryg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] simplex-chat-desktop: add libnotify as a dependency
Date: Tue, 19 May 2026 10:47:01 +0000
Message-ID: <521895.patch.8e34acbb5d76@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/8e34acbb5d7616dfe3e691f0c2912a57f7c553a3
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without libnotify available in the AppImage's FHS environment, the app,
on some systems, falls back to rendering its own in-window pop-ups
instead of dispatching notifications via the system's
org.freedesktop.Notifications service. Desktop environments like
KDE Plasma ship their own notification server but do not pull in
libnotify, leaving users with the fallback.

Resolves #479493

(cherry picked from commit 0230dea7a732d61429db8c7b8c3ad76a9f8fe30e)
---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 6ef16071d7a8..008c17992d87 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -33,6 +33,8 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  extraPkgs = pkgs: [ pkgs.libnotify ];
+
   extraBwrapArgs = [
     "--setenv _JAVA_AWT_WM_NONREPARENTING 1"
   ];
