From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Revert "sentencepiece: mark as broken on Darwin (can remove after 0.2.1 release)"
Date: Sun, 14 Dec 2025 02:07:11 +0000
Message-ID: <470582.patch.c60dec920f27@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582/commits/c60dec920f27591c34bfe7ab669e0446273dd14b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0daf5783734639a5e350ed2dc7afabca8194561e.
---
 pkgs/by-name/se/sentencepiece/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/se/sentencepiece/package.nix b/pkgs/by-name/se/sentencepiece/package.nix
index cb1fcc4c802d..b6fbb72b18ee 100644
--- a/pkgs/by-name/se/sentencepiece/package.nix
+++ b/pkgs/by-name/se/sentencepiece/package.nix
@@ -48,8 +48,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ pashashocky ];
-    # sentencepiece 0.2.1 segfaults on darwin when instantiated
-    # See https://github.com/NixOS/nixpkgs/issues/466092
-    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
   };
 }
