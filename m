From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/87] haskell.packages.ghc914.calligraphy: fix
Date: Tue, 01 Dec 2026 15:28:52 +0000
Message-ID: <596149.patch.a34afcca24d0@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/a34afcca24d0f4f82b6f93096f40041639e585cf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 926d0e44924f..f80e69d61849 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2137,6 +2137,12 @@ with haskellLib;
       url = "https://github.com/jonascarpay/calligraphy/commit/c9460275cad58e98be590a4fe5d257722703ed7f.patch";
       hash = "sha256-xxzOA6UlENKH000YYA1Hfkaov0Osc/lNb6Zw8IKd5U4=";
     })
+    (fetchpatch {
+      name = "support-ghc-914.patch";
+      url = "https://github.com/jonascarpay/calligraphy/commit/546980f7eeeb2a3f34f56d6db0e2235aec09d683.patch";
+      includes = [ "src/*" ];
+      hash = "sha256-1WGvlxjimPTib9Ww9XRwkEERqUKQe9iFyIaHm6sjqfA=";
+    })
   ] super.calligraphy;
 
   # BSON defaults to requiring network instead of network-bsd which is
