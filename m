From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opensaml-cpp: fix build on darwin
Date: Fri, 13 Nov 2026 15:57:02 +0000
Message-ID: <587738.patch.5ef514723cac@nixpkgs.nixlore.dev>
In-Reply-To: <587738@nixpkgs.nixlore.dev>
References: <587738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587738/commits/5ef514723cacf33d3c132848ccbb7de7c79eb3e2
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensaml-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
index 9d8a40c7b7a6..eb0d2d3e301a 100644
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ b/pkgs/by-name/op/opensaml-cpp/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-boost=${boost.dev}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=c++14";
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { CXXFLAGS = "-std=c++14"; };
 
   enableParallelBuilding = true;
 
