From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] gccNGPackages.libquadmath: keep `longlong.h` in the source
Date: Fri, 28 Aug 2026 05:33:11 +0000
Message-ID: <557254.patch.853bc44bad24@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254/commits/853bc44bad240304e0fd79c42edc48f19f4ff8ad
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`printf/gmp-impl.h` includes `longlong.h`, and the `Makefile` looks for it in
`../include`, but the source subset never copied that directory:

    gmp-impl.h:71:10: fatal error: longlong.h: No such file or directory

`libiberty`, `libgomp` and `libstdcxx` all copy `include` already; do the
same. Not new in 16 -- 15 fails the same way, so nothing had built this.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../compilers/gcc/ng/common/libquadmath/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix b/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
index 41e309459027..21255892d2a0 100644
--- a/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libquadmath/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
 
       cp -r libquadmath "$out"
 
+      # `printf/gmp-impl.h` includes `longlong.h`, which lives here; the
+      # `Makefile` already looks in `../include` for it.
+      cp -r include "$out"
+
       cp config.guess "$out"
       cp config.rpath "$out"
       cp config.sub "$out"
