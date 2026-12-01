From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gotify-desktop: unbreak on darwin
Date: Tue, 01 Dec 2026 13:00:42 +0000
Message-ID: <596097.patch.32dd3ba63562@nixpkgs.nixlore.dev>
In-Reply-To: <596097@nixpkgs.nixlore.dev>
References: <596097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596097/commits/32dd3ba63562b7f9b15421d6c10aafc29534c585
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/go/gotify-desktop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/go/gotify-desktop/package.nix b/pkgs/by-name/go/gotify-desktop/package.nix
index 0ff4dd53a457..3758cedeeb92 100644
--- a/pkgs/by-name/go/gotify-desktop/package.nix
+++ b/pkgs/by-name/go/gotify-desktop/package.nix
@@ -4,7 +4,6 @@
   rustPlatform,
   openssl,
   pkg-config,
-  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,7 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       genofire
     ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "gotify-desktop";
   };
 })
