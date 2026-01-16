From: "Metehan Yurtseven" <metehan.yurtseven@itsolutions-gg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprvoice: added whisperPkg option and removed withWhisper
Date: Fri, 16 Jan 2026 22:51:17 +0000
Message-ID: <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
In-Reply-To: <480836@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836/commits/1e0453678f537364370febb8c921773bd58aadeb
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprvoice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
index 9e230da841b8..2bdc01aeb1d2 100644
--- a/pkgs/by-name/hy/hyprvoice/package.nix
+++ b/pkgs/by-name/hy/hyprvoice/package.nix
@@ -10,7 +10,7 @@
   wtype,
   ydotool,
   libnotify,
-  withWhisper ? true,
+  whisperPkg ? whisper-cpp,
 }:
 buildGoModule (finalAttrs: {
   pname = "hyprvoice";
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
             ydotool
             libnotify
           ]
-          ++ lib.optionals withWhisper [ whisper-cpp ]
+          ++ lib.optionals (whisperPkg != null) [ whisperPkg ]
         )
       }
   '';
