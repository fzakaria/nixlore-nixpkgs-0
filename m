From: "Tommy Bidne" <tbidne@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.gitrev-typed: unbreak for ghc 9.10, 9.12
Date: Mon, 04 Aug 2025 01:14:40 +0000
Message-ID: <430803.patch.0efb133807ad@nixpkgs.nixlore.dev>
In-Reply-To: <430803@nixpkgs.nixlore.dev>
References: <430803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430803/commits/0efb133807adc55ba86c0597d5fab0a916fc70a7
X-GitHub-Login: tbidne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.10.x.nix            | 6 ++++++
 .../haskell-modules/configuration-ghc-9.12.x.nix            | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
index 6a5a0b61cf5b..2ed24a2acd18 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
@@ -101,4 +101,10 @@ in
   fsnotify = dontCheck super.fsnotify; # https://github.com/haskell-fswatch/hfsnotify/issues/115
   hinotify = pkgs.haskell.lib.dontCheck super.hinotify; # https://github.com/kolmodin/hinotify/issues/38
   monad-dijkstra = dontCheck super.monad-dijkstra; # needs hlint 3.10
+
+  #
+  # Unbreaking
+  #
+  # 2025-08-04: Requires filepath >= 1.5.0.1 <=> GHC >= 9.10
+  gitrev-typed = unmarkBroken super.gitrev-typed;
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 4e463124bec0..0a2c4fab2c69 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -131,6 +131,12 @@ with haskellLib;
     assert super.ghc.version == "9.12.2";
     dontCheck super.interpolate;
 
+  #
+  # Unbreaking
+  #
+  # 2025-08-04: Requires filepath >= 1.5.0.1 <=> GHC >= 9.10
+  gitrev-typed = unmarkBroken super.gitrev-typed;
+
   #
   # Multiple issues
   #
