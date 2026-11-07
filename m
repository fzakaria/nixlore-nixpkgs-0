From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coin-utils: 2.11.10 -> 2.11.13
Date: Sat, 07 Nov 2026 16:50:55 +0000
Message-ID: <584571.patch.f942362f644f@nixpkgs.nixlore.dev>
In-Reply-To: <584571@nixpkgs.nixlore.dev>
References: <584571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584571/commits/f942362f644f9d7dc444204f9c6ae91dcca77649
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coin-utils/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/coin-utils/package.nix b/pkgs/by-name/co/coin-utils/package.nix
index 9dc46b2da028..ac91868ea78d 100644
--- a/pkgs/by-name/co/coin-utils/package.nix
+++ b/pkgs/by-name/co/coin-utils/package.nix
@@ -2,29 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.11.10";
+  version = "2.11.13";
   pname = "coinutils";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "CoinUtils";
     rev = "releases/${finalAttrs.version}";
-    hash = "sha256-Rbm45HRbRKQ6Cdup+gvKJ1xkK1HKG3irR5AIjhLer7g=";
+    hash = "sha256-fxg6kbCY9cMdJhNGddR9/qUxiR6KamUSDyzW8JxFlbo=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/coin-or/CoinUtils/commit/1700ed92c2bc1562aabe65dee3b4885bd5c87fb9.patch";
-      stripLen = 1;
-      extraPrefix = "CoinUtils/";
-      hash = "sha256-8S6XteZvoJlL+5MWiOrW7HXsdcnzpuEFTyzX9qg7OUY=";
-    })
-  ];
-
   doCheck = true;
 
   meta = {
