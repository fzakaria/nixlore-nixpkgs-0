From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go: remove GO_EXTLINK_ENABLED
Date: Thu, 05 Nov 2026 18:48:10 +0000
Message-ID: <583737.patch.bdf0965d0821@nixpkgs.nixlore.dev>
In-Reply-To: <583737@nixpkgs.nixlore.dev>
References: <583737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583737/commits/bdf0965d08219f2e81ba9e82708722c349bbeaeb
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105184810.-fMT3e_10Pn1le-INk-5AfeFT_LhFNJPReYn_c-jUzw@z>

---
 pkgs/development/compilers/go/generic.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index e50fae2fa9f9..d0cdb35e5f9f 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -96,20 +96,6 @@ lib.extendMkDerivation {
         # building the toolchain for hostPlatform (passed as GOOS/GOARCH above)
         CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
         CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
-      }
-      // lib.optionalAttrs (!lib.systems.equals stdenv.buildPlatform stdenv.targetPlatform) {
-        # Prefer external linker for cross when CGO is supported, since
-        # we haven't taught go's internal linker to pick the correct ELF
-        # interpreter for cross
-        # When CGO is not supported we rely on static binaries being built
-        # since they don't need an ELF interpreter
-
-        # Without an equivalent, pkgsStatic builds fail. See for some extra context
-        # https://github.com/NixOS/nixpkgs/issues/582185
-
-        # TODO: Clean this up. Out-of-tree users should almost never be hitting this case,
-        # except through buildGoModule, so we have relative freedom in doing so.
-        GO_EXTLINK_ENABLED = finalAttrs.env.CGO_ENABLED;
       };
 
       buildPhase = ''
