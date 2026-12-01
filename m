From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] tclPackages.rl_json: unbreak on darwin
Date: Tue, 01 Dec 2026 09:22:04 +0000
Message-ID: <596030.patch.b50d8613b142@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030/commits/b50d8613b14232599543f756f4f6e2999ca8b1e2
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
index 963a975565f7..b59ec3a9c426 100644
--- a/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
+++ b/pkgs/development/tcl-modules/by-name/rl/rl_json/package.nix
@@ -53,7 +53,5 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = tcl.meta.platforms;
-    # From version 0.15.1: 'endian.h' file not found
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
