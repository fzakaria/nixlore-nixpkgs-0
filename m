From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalwart_0_16: increase maxSilent timeout to 4 hours
Date: Mon, 20 Jul 2026 09:12:00 +0000
Message-ID: <543775.patch.c786bb30ef74@nixpkgs.nixlore.dev>
In-Reply-To: <543775@nixpkgs.nixlore.dev>
References: <543775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543775/commits/c786bb30ef74dd598e30905b0cbdb2139a01649a
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux build fails on hydra currently due to no logs being
printed for a long time:
https://hydra.nixos.org/build/337495812

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/st/stalwart_0_16/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 675ae66a9306..e160514c967f 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -298,7 +298,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         redistributable = false;
       }
     ];
-
+    maxSilent = 14400; # 4 hours
     mainProgram = "stalwart";
     maintainers = with lib.maintainers; [
       happysalada
