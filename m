From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] bazel_7: split patchelf invocations for bootstrap binary
Date: Fri, 31 Oct 2025 18:53:30 +0000
Message-ID: <457326.patch.ca80adaa301d@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/ca80adaa301d841401cf2ce87a0a69fea3f5bf9a
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prebuilt bootstrap binary is non-PIE. With patchelf 0.19.2,
autoPatchelfHook setting both the interpreter and the RPATH in one
invocation overlaps a read-only LOAD segment with .dynamic, so ld.so
segfaults writing DT_DEBUG before bazel even starts. This only bites
when the bazelDeps FOD has to be rebuilt, e.g. on a version bump.

Patch the RPATH and the interpreter in two separate passes instead.

See https://github.com/NixOS/patchelf/issues/674

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ba/bazel_7/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index 13ea1b2659d0..e2ad6ac85830 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -9,7 +9,6 @@
   fetchpatch,
   writeShellApplication,
   makeBinaryWrapper,
-  autoPatchelfHook,
   buildFHSEnv,
   # this package (through the fixpoint glass)
   # TODO probably still need for tests at some point
@@ -133,8 +132,7 @@ let
     nativeBuildInputs = defaultShellUtils;
     buildInputs = [
       stdenv.cc.cc
-    ]
-    ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
+    ];
 
     dontUnpack = true;
     dontPatch = true;
@@ -149,10 +147,20 @@ let
       runHook postInstall
     '';
 
-    postFixup = ''
-      wrapProgram $out/bin/bazel \
-        --prefix PATH : ${lib.makeBinPath nativeBuildInputs}
-    '';
+    # The bootstrap binary is non-PIE (ET_EXEC). patchelf 0.19.2 corrupts the
+    # program headers of such binaries when the interpreter and the RPATH are
+    # set in a single invocation (as autoPatchelfHook does), leaving .dynamic
+    # mapped read-only and crashing ld.so. Patch them in two separate passes.
+    # See https://github.com/NixOS/patchelf/issues/674
+    postFixup =
+      lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+        patchelf --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc ]} $out/bin/bazel
+        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/bazel
+      ''
+      + ''
+        wrapProgram $out/bin/bazel \
+          --prefix PATH : ${lib.makeBinPath nativeBuildInputs}
+      '';
 
     meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
