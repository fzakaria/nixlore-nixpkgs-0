From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: add hyprland-uwsm to passthru.providedSessions
Date: Fri, 09 Jan 2026 17:06:08 +0000
Message-ID: <478472.patch.4458925b0f1a@nixpkgs.nixlore.dev>
In-Reply-To: <478472@nixpkgs.nixlore.dev>
References: <478472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478472/commits/4458925b0f1aab5c5d5da39686453ddcc07b79ac
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix issue with displayManager `defaultSession` not accepting the string
since it's missing from the lookup it does with
`passthru.providedSessions`.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/hy/hyprland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 6a2356b951d2..6fb149c7fb6f 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -214,7 +214,7 @@ customStdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    providedSessions = [ "hyprland" ];
+    providedSessions = [ "hyprland" ] ++ optionals withSystemd [ "hyprland-uwsm" ];
     updateScript = ./update.sh;
   };
 
