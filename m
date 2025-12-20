From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catch2_3: turn on BUILD_SHARED_LIBS
Date: Sat, 20 Dec 2025 11:03:37 +0000
Message-ID: <472673.patch.d1edf1ac1b87@nixpkgs.nixlore.dev>
In-Reply-To: <472673@nixpkgs.nixlore.dev>
References: <472673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472673/commits/d1edf1ac1b87675bbe91ba5f6e2c2def6e068379
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/402019/files#r2197618367
---
 pkgs/by-name/ca/catch2_3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index 586fa9f3d9ed..cd82db836bb5 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
     "-DCATCH_DEVELOPMENT_BUILD=ON"
     "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
     "-DCATCH_ENABLE_WERROR=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
   ]
   ++ lib.optionals (stdenv.cc.isClang && doCheck) [
     # test has a faulty path normalization technique that won't work in
