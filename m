From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc914.calligraphy: fix
Date: Tue, 01 Dec 2026 13:53:58 +0000
Message-ID: <596119.patch.bb11c2080bc5@nixpkgs.nixlore.dev>
In-Reply-To: <596119@nixpkgs.nixlore.dev>
References: <596119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596119/commits/bb11c2080bc5a3ba8f813f31eda457cc2369769a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a34afcca24d0f4f82b6f93096f40041639e585cf)
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fb779f5e75c1..c3929f9bb9bf 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2118,6 +2118,12 @@ with haskellLib;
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
