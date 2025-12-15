From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-language-server: Disable broken hlint plugin on ghc 9.10
Date: Mon, 15 Dec 2025 08:11:08 +0000
Message-ID: <470952.patch.e61a25d3945c@nixpkgs.nixlore.dev>
In-Reply-To: <470952@nixpkgs.nixlore.dev>
References: <470952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470952/commits/e61a25d3945c96a5a1914fb219fb30954e9c04b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c4c6ebdd5577853404af0b1937ea4114e7c80a8)
---
 pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 7dc391912154..ca028a636478 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -90,4 +90,8 @@ in
   #
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
   monad-dijkstra = dontCheck super.monad-dijkstra; # needs hlint 3.10
+
+  # Workaround https://github.com/haskell/haskell-language-server/issues/4674
+  haskell-language-server = haskellLib.disableCabalFlag "hlint" super.haskell-language-server;
+
 }
