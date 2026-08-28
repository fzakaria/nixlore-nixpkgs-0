From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gccNGPackages.libstdcxx: keep target-specific `gthr` headers in the source
Date: Fri, 28 Aug 2026 03:01:40 +0000
Message-ID: <557234.patch.f54b73e9cf5f@nixpkgs.nixlore.dev>
In-Reply-To: <557234@nixpkgs.nixlore.dev>
References: <557234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557234/commits/f54b73e9cf5f9b9235cc8eb72b7df8e9bb2cf848
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libstdc++'s rule for `gthr-default.h` names the thread header it wants
by its path relative to the tree root. For the POSIX model that is
`libgcc/gthr-posix.h`, which the trimmed source already carried, so this
went unnoticed; other models live under `libgcc/config/<cpu>/`, and the
build stops with

    No rule to make target '.../libgcc/config/i386/gthr-win32.h'

Copy those in with their directory structure intact.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../compilers/gcc/ng/common/libstdcxx/default.nix          | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
index f772e4c8f64f..45bc1b47e226 100644
--- a/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libstdcxx/default.nix
@@ -57,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
       cp libgcc/gthr*.h "$out/libgcc"
       cp libgcc/unwind-pe.h "$out/libgcc"
 
+    ''
+    # Target-specific `gthr` headers live under `libgcc/config/<cpu>/` rather
+    # than at the top of `libgcc`, and libstdc++'s `gthr-default.h` rule names
+    # them by path relative to the tree root, so reproduce that layout.
+    + ''
+      cp --parents libgcc/config/*/gthr*.h "$out"
+
       cp -r libstdc++-v3 "$out"
 
       cp -r libiberty "$out"
