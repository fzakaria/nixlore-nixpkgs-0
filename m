From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] llvmPackages_22.compiler-rt: improve conditional precision
Date: Sun, 02 Aug 2026 22:04:29 +0000
Message-ID: <548595.patch.75568a3200c1@nixpkgs.nixlore.dev>
In-Reply-To: <548595@nixpkgs.nixlore.dev>
References: <548595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548595/commits/75568a3200c13e4edac864516dba4257df311dda
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of 22 the upstream commit is
https://github.com/llvm/llvm-project/commit/9b722024f1be0a5238147ec28ae45f0990a853ac
(which reaches tags 22.1.5+, by github.com UI)

Practical issue solved by this is most pkgsRocm based on 22.0.0:
https://hydra.nixos.org/build/339955996/nixlog/3/tail
---
 pkgs/development/compilers/llvm/common/compiler-rt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 1967905462da..567462e3eba6 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     relative = "compiler-rt";
   })
   # Linux removed `linux/scc.h`, which breaks building compiler-rt. Upstream LLVM has fixed it in LLVM 22 and 23.
-  ++ lib.optional (lib.strings.versionOlder (lib.versions.major release_version) "22") (fetchpatch {
+  ++ lib.optional (lib.strings.versionOlder version "22.1.5") (fetchpatch {
     url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch?full_index=1";
     hash = "sha256-Av6CN95XjdUagIKh3AAjD0UK8r01fDz0cD0BLjZ70dg=";
     relative = "compiler-rt";
