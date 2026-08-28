From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] gccNGPackages.gfortran: put `libquadmath` on the link path
Date: Fri, 28 Aug 2026 05:33:12 +0000
Message-ID: <557254.patch.dc9b0fcb6a82@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254/commits/dc9b0fcb6a823ca5b83fd6ea718eece8329cafe1
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgfortran.spec`, which the driver reads out of the `libgfortran` directory
the wrapper already names, links `-lquadmath` unconditionally -- and does so
even though `libgfortran` is configured `--disable-libquadmath`, which
governs building the library rather than the reference to it.

Nothing put that library anywhere the driver would look, so linking any
Fortran failed. Not new in 16; 15 has the same spec.

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/compilers/gcc/ng/common/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 7c9395528e4f..2a129f909ad7 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -187,6 +187,9 @@ makeScopeWithSplicing' {
           ++ [
             "-B${targetGccPackages.libstdcxx}/lib"
             "-B${targetGccPackages.libgfortran}/lib/"
+            # `libgfortran.spec`, which the driver reads from the directory
+            # above, links `-lquadmath` unconditionally.
+            "-B${targetGccPackages.libquadmath}/lib"
           ]
           ++ threadsCflags;
         };
