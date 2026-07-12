From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpad: fix build on musl and modernise
Date: Sun, 12 Jul 2026 11:37:14 +0000
Message-ID: <541021.patch.ec145f08f2d7@nixpkgs.nixlore.dev>
In-Reply-To: <541021@nixpkgs.nixlore.dev>
References: <541021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541021/commits/ec145f08f2d7b19808d3e23c614abab2a5221e8d
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breakpad/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/breakpad/package.nix b/pkgs/by-name/br/breakpad/package.nix
index b6785405496c..9853e94d8975 100644
--- a/pkgs/by-name/br/breakpad/package.nix
+++ b/pkgs/by-name/br/breakpad/package.nix
@@ -13,17 +13,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "breakpad";
-
   version = "2024.02.16";
 
+  __structuredAttrs = true;
+
   src = fetchgit {
     url = "https://chromium.googlesource.com/breakpad/breakpad";
     rev = "v${finalAttrs.version}";
     hash = "sha256-yk+TSzjmAr9QMTYduKVe/Aizph/NNmSS385pvGJckiQ=";
   };
 
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
   buildInputs = [ zlib ];
 
+  configureFlags = lib.optionals stdenv.hostPlatform.isMusl [ "--disable-tools" ];
+
   postUnpack = ''
     ln -s ${lss} $sourceRoot/src/third_party/lss
   '';
