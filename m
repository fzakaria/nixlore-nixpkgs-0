From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-mirror: drop rofi from wl-present PATH wrapper
Date: Mon, 01 Jun 2026 23:48:01 +0000
Message-ID: <526934.patch.b43f4400b9b1@nixpkgs.nixlore.dev>
In-Reply-To: <526934@nixpkgs.nixlore.dev>
References: <526934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526934/commits/b43f4400b9b18c364fbd7b046e486fbb695c04e3
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be any dmenu-compatible tool and rofi has a rather large (closure) size
---
 pkgs/by-name/wl/wl-mirror/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-mirror/package.nix b/pkgs/by-name/wl/wl-mirror/package.nix
index 4026c59d50dd..d2698fa105c9 100644
--- a/pkgs/by-name/wl/wl-mirror/package.nix
+++ b/pkgs/by-name/wl/wl-mirror/package.nix
@@ -16,14 +16,12 @@
   installShellFiles,
   pipectl,
   slurp,
-  rofi,
   scdoc,
 }:
 
 let
   wl-present-binpath = lib.makeBinPath [
     pipectl
-    rofi
     slurp
     (placeholder "out")
   ];
