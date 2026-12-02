From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] bic: unbreak on darwin
Date: Wed, 02 Dec 2026 03:16:16 +0000
Message-ID: <596391.patch.5f2e4cbe672c@nixpkgs.nixlore.dev>
In-Reply-To: <596391@nixpkgs.nixlore.dev>
References: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391/commits/5f2e4cbe672c0833d894da7b28ac46ff64297156
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/bi/bic/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
index 130894cd6d09..62e52959a066 100644
--- a/pkgs/by-name/bi/bic/package.nix
+++ b/pkgs/by-name/bi/bic/package.nix
@@ -58,7 +58,5 @@ stdenv.mkDerivation {
     homepage = "https://github.com/hexagonal-sun/bic";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ hexagonal-sun ];
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
 }
