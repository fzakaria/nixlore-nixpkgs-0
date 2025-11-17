From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bayescan: fix cross
Date: Mon, 17 Nov 2025 07:46:12 +0000
Message-ID: <462506.patch.560ea96bb606@nixpkgs.nixlore.dev>
In-Reply-To: <462506@nixpkgs.nixlore.dev>
References: <462506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462506/commits/560ea96bb6068f91cc70ad5b10ab393ad1237fec
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bayescan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bayescan/package.nix b/pkgs/by-name/ba/bayescan/package.nix
index 7fc5e767c470..097f1f17f6dc 100644
--- a/pkgs/by-name/ba/bayescan/package.nix
+++ b/pkgs/by-name/ba/bayescan/package.nix
@@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
   sourceRoot = "BayeScan${version}/source";
 
   postPatch = ''
-    substituteInPlace Makefile --replace "-static" "" \
-                               --replace "g++" "c++"
+    substituteInPlace Makefile --replace-fail "-static" "" \
+                               --replace-fail "g++" "${stdenv.cc.targetPrefix}c++"
   '';
 
   installPhase = ''
