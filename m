From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termbench-pro: use glaze without openssl
Date: Mon, 15 Dec 2025 21:54:31 +0000
Message-ID: <471162.patch.7e033159b9c1@nixpkgs.nixlore.dev>
In-Reply-To: <471162@nixpkgs.nixlore.dev>
References: <471162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471162/commits/7e033159b9c1e73bba9538f2fcc55fb168379624
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c4543f32897bf1e0444d27ca1f6a8782612bc11)
---
 pkgs/by-name/te/termbench-pro/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termbench-pro/package.nix b/pkgs/by-name/te/termbench-pro/package.nix
index a2012aedfcea..6ac6f19f1848 100644
--- a/pkgs/by-name/te/termbench-pro/package.nix
+++ b/pkgs/by-name/te/termbench-pro/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     fmt
-    glaze
+    (glaze.override { enableSSL = false; })
   ];
 
   installPhase = ''
