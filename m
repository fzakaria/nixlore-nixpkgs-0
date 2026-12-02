From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mynewt-newtmgr: unbreak on darwin
Date: Wed, 02 Dec 2026 04:03:20 +0000
Message-ID: <596411.patch.95035efe13f9@nixpkgs.nixlore.dev>
In-Reply-To: <596411@nixpkgs.nixlore.dev>
References: <596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596411/commits/95035efe13f9448c363f3505ad6080510cae4176
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/my/mynewt-newtmgr/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/my/mynewt-newtmgr/package.nix b/pkgs/by-name/my/mynewt-newtmgr/package.nix
index 405a122b91ed..7e32c3af86bf 100644
--- a/pkgs/by-name/my/mynewt-newtmgr/package.nix
+++ b/pkgs/by-name/my/mynewt-newtmgr/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  stdenv,
   testers,
   mynewt-newtmgr,
 }:
@@ -34,7 +33,5 @@ buildGoModule (finalAttrs: {
     '';
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bezmuth ];
-    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
