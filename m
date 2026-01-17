From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: fix incorrect substituteInPlace pattern
Date: Sat, 17 Jan 2026 10:48:00 +0000
Message-ID: <480983.patch.ec0d4a304ef1@nixpkgs.nixlore.dev>
In-Reply-To: <480983@nixpkgs.nixlore.dev>
References: <480983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480983/commits/ec0d4a304ef1e8dd2fb0d8e7c00089d1e815379b
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes plugin compilation due to incorrect paths. #480513
---
 pkgs/by-name/hy/hyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 215cc6a4560b..4367c0017790 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -108,9 +108,9 @@ customStdenv.mkDerivation (finalAttrs: {
 
     # Remove extra @PREFIX@ to fix pkg-config paths
     substituteInPlace hyprland.pc.in \
-      --replace-fail  @PREFIX@ ""
+      --replace-fail  "@PREFIX@/" ""
     substituteInPlace example/hyprland.desktop.in \
-      --replace-fail  @PREFIX@ ""
+      --replace-fail  "@PREFIX@/" ""
   '';
 
   # variables used by CMake, and shown in `hyprctl version`
