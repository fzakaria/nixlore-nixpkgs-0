From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] go-mtpfs: unbreak on darwin
Date: Wed, 02 Dec 2026 03:16:20 +0000
Message-ID: <596391.patch.a3225f61b345@nixpkgs.nixlore.dev>
In-Reply-To: <596391@nixpkgs.nixlore.dev>
References: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391/commits/a3225f61b3454deb19e2feecfefb9928ba53002d
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/go/go-mtpfs/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/go/go-mtpfs/package.nix b/pkgs/by-name/go/go-mtpfs/package.nix
index 8206df8f0b10..ed54f7896d6a 100644
--- a/pkgs/by-name/go/go-mtpfs/package.nix
+++ b/pkgs/by-name/go/go-mtpfs/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   pkg-config,
@@ -39,7 +38,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/hanwen/go-mtpfs";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kamadorueda ];
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "go-mtpfs";
   };
 })
