From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imager: use gnu17 for build
Date: Sun, 17 May 2026 10:10:31 +0000
Message-ID: <521206.patch.97fba1e6e3b6@nixpkgs.nixlore.dev>
In-Reply-To: <521206@nixpkgs.nixlore.dev>
References: <521206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521206/commits/97fba1e6e3b6b15c01d1e0e2e58abc5b9dba88c6
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imager/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
index a6834459fc68..8fb7ad4cd2ea 100644
--- a/pkgs/by-name/im/imager/package.nix
+++ b/pkgs/by-name/im/imager/package.nix
@@ -64,8 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./numpy-header.patch
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument";
-  env.CFLAGS = "-std=gnu17";
+  env.NIX_CFLAGS_COMPILE = toString [
+    (lib.optionals stdenv.cc.isClang "-Wno-unused-command-line-argument")
+    "-std=gnu17"
+  ];
 
   # Workaround for https://github.com/NixOS/nixpkgs/issues/304528
   env.GAG_CPP = if stdenv.hostPlatform.isDarwin then "${gfortran.outPath}/bin/cpp" else "cpp";
