From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsignal-jni: move env variables into env
Date: Wed, 19 Aug 2026 19:53:49 +0000
Message-ID: <554442.patch.671e9683c26a@nixpkgs.nixlore.dev>
In-Reply-To: <554442@nixpkgs.nixlore.dev>
References: <554442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554442/commits/671e9683c26a24492263a44de053bd142ca6ed77
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-cli/libsignal-jni.nix | 29 ++++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index 20e92964728e..65733006495f 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -34,16 +34,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gitMinimal # needed by boring-sys build script
   ];
 
-  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+  env = {
+    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
 
-  # bindgen needs to find C headers (stdlib.h etc.)
-  # On Linux, libc headers are in a separate .dev output; on Darwin they
-  # come from the SDK and libclang already knows where to find them.
-  BINDGEN_EXTRA_CLANG_ARGS =
-    if stdenv.hostPlatform.isDarwin then
-      "-isystem ${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.libclang.version}/include"
-    else
-      "-isystem ${stdenv.cc.libc.dev}/include -isystem ${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.libclang.version}/include";
+    # bindgen needs to find C headers (stdlib.h etc.)
+    # On Linux, libc headers are in a separate .dev output; on Darwin they
+    # come from the SDK and libclang already knows where to find them.
+    BINDGEN_EXTRA_CLANG_ARGS =
+      if stdenv.hostPlatform.isDarwin then
+        "-isystem ${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.libclang.version}/include"
+      else
+        "-isystem ${stdenv.cc.libc.dev}/include -isystem ${llvmPackages.libclang.lib}/lib/clang/${lib.versions.major llvmPackages.libclang.version}/include";
+
+    RUSTFLAGS = "--cfg aes_armv8 --cfg tokio_unstable";
+    BORING_BSSL_SOURCE_EXTERNAL = "0";
+  };
 
   buildAndTestSubdir = "rust/bridge/jni";
 
@@ -52,12 +57,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "libsignal-jni"
   ];
 
-  RUSTFLAGS = "--cfg aes_armv8 --cfg tokio_unstable";
-
-  env = {
-    BORING_BSSL_SOURCE_EXTERNAL = "0";
-  };
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/lib
