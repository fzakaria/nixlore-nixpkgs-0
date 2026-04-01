From: "Enrico Stemmer" <enrico@h3rmt.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshell: add missing libdrm headers
Date: Wed, 01 Apr 2026 14:37:14 +0000
Message-ID: <505711.patch.a05a5f1a6caa@nixpkgs.nixlore.dev>
In-Reply-To: <505711@nixpkgs.nixlore.dev>
References: <505711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505711/commits/a05a5f1a6caadaa8dca3956ec9199d1adf4ffce5
X-GitHub-Login: H3rmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds libdrm to headers available at runtime to build hyprland plugin
---
 pkgs/by-name/hy/hyprshell/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
index d7e14c60df11..98c764c9b855 100644
--- a/pkgs/by-name/hy/hyprshell/package.nix
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -9,6 +9,7 @@
   gcc,
   pixman,
   libadwaita,
+  libdrm,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -45,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
             pixman
           ]
         )
-      }'
+      }:${libdrm.dev}/include/libdrm'
     )
   '';
 
