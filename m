From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imager: use gnu17 for build
Date: Sun, 17 May 2026 10:10:30 +0000
Message-ID: <521206.patch.9f74d7db0f6a@nixpkgs.nixlore.dev>
In-Reply-To: <521206@nixpkgs.nixlore.dev>
References: <521206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521206/commits/9f74d7db0f6afed3837d20e8eb6e9803d02c6c72
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
index d21c94272127..a6834459fc68 100644
--- a/pkgs/by-name/im/imager/package.nix
+++ b/pkgs/by-name/im/imager/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
+  env.CFLAGS = "-std=gnu17";
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
   env.GAG_CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
