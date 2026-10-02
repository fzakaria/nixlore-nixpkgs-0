From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: fix shared library with modern llvm bintools
Date: Fri, 02 Oct 2026 16:05:45 +0000
Message-ID: <569494.patch.82e9e3c3e886@nixpkgs.nixlore.dev>
In-Reply-To: <569494@nixpkgs.nixlore.dev>
References: <569494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569494/commits/82e9e3c3e88677b9c0f351f30be6b70232153ba3
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On FreeBSD and other platforms using modern bintools,
the linker will fail if given undefined versions in the version map.

The zlib configure script in its infinite wisdom uses an incorrect
version script during its test compile to determine if shared libraries
work, so always fails.
---
 pkgs/development/libraries/zlib/default.nix | 22 ++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 6d985093d9d3..459427ad5ade 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -103,13 +103,21 @@ stdenv.mkDerivation (finalAttrs: {
       done
     '';
 
-  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-    # As zlib takes part in the stdenv building, we don't want references
-    # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
-    NIX_CFLAGS_COMPILE = toString (
-      [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
-    );
-  };
+  env =
+    lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
+      # As zlib takes part in the stdenv building, we don't want references
+      # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
+      NIX_CFLAGS_COMPILE = toString (
+        [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
+      );
+    }
+    //
+      lib.optionalAttrs (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17")
+        {
+          # https://reviews.llvm.org/D135402
+          # Without this flag configure decides that it cannot build shared libraries and does not make a libz.so
+          NIX_LDFLAGS = "--undefined-version";
+        };
 
   # We don't strip on static cross-compilation because of reports that native
   # stripping corrupted the target library; see commit 12e960f5 for the report.
