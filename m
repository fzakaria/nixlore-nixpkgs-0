From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] motion: unbreak on darwin
Date: Tue, 01 Dec 2026 14:04:17 +0000
Message-ID: <596122.patch.1cdcc931a294@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122/commits/1cdcc931a2948e8696078bae4cdfce1996ca5073
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/mo/motion/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mo/motion/package.nix b/pkgs/by-name/mo/motion/package.nix
index 7b81bcdf3b83..027feca0a18a 100644
--- a/pkgs/by-name/mo/motion/package.nix
+++ b/pkgs/by-name/mo/motion/package.nix
@@ -47,8 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
       veprbl
     ];
     platforms = lib.platforms.unix;
-    # never built on aarch64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "motion";
   };
 })
