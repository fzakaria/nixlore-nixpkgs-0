From: "Daphne Preston-Kendal" <git@dpk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: Remove Darwin from badPlatforms
Date: Sun, 15 Feb 2026 13:02:01 +0000
Message-ID: <490656.patch.fbca4987d28e@nixpkgs.nixlore.dev>
In-Reply-To: <490656@nixpkgs.nixlore.dev>
References: <490656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490656/commits/fbca4987d28ec71d504e1ad21bf08e2e2c82d736
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears 8.17 or 9.0 fixed the problem on Darwin. Darwin was removed
from `badPlatforms` for `racket-minimal` in
d59541c99eae2df7cbfcff0200ea6ca4848315b3, but not for `racket` itself.
---
 pkgs/by-name/ra/racket/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
index 03ed6377f94d..6a21275de5ab 100644
--- a/pkgs/by-name/ra/racket/package.nix
+++ b/pkgs/by-name/ra/racket/package.nix
@@ -128,7 +128,6 @@ minimal.overrideAttrs (
         GUIs and charts.
       '';
       platforms = lib.platforms.unix;
-      badPlatforms = lib.platforms.darwin;
     };
   }
 )
