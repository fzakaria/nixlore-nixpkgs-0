From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xml-tooling-c: fix build on darwin
Date: Fri, 13 Nov 2026 15:57:01 +0000
Message-ID: <587738.patch.d3bbf7f5b92a@nixpkgs.nixlore.dev>
In-Reply-To: <587738@nixpkgs.nixlore.dev>
References: <587738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587738/commits/d3bbf7f5b92a692f61e1aafd6b8fa7feafa04c39
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xml-tooling-c/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xml-tooling-c/package.nix b/pkgs/by-name/xm/xml-tooling-c/package.nix
index 0afacdb47554..45aa4ecfe1de 100644
--- a/pkgs/by-name/xm/xml-tooling-c/package.nix
+++ b/pkgs/by-name/xm/xml-tooling-c/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-boost=${boost.dev}"
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=c++14";
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { CXXFLAGS = "-std=c++14"; };
 
   enableParallelBuilding = true;
 
