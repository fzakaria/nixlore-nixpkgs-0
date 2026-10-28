From: "Jakuzure" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: drop obsolete darwin SDK path substitution
Date: Wed, 28 Oct 2026 14:05:08 +0000
Message-ID: <580069.patch.d91a52cf3c65@nixpkgs.nixlore.dev>
In-Reply-To: <580069@nixpkgs.nixlore.dev>
References: <580069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580069/commits/d91a52cf3c65448557bb3e36ba0a359d95691983
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redis 8.10.3 (redis/redis#15978) replaced the hardcoded
/Library/Developer/CommandLineTools SDK path in the module Makefiles
with `xcrun --show-sdk-path`, so the `--replace-fail` substitution no
longer matches and the build fails in patchPhase on darwin.

apple-sdk propagates xcbuild.xcrun, which resolves the SDK path to
$SDKROOT, so the upstream Makefiles work in the sandbox as is.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/redis/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 74926317c207..9f6dfd07b0a5 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch2,
-  apple-sdk,
   jemalloc,
   pkg-config,
   nixosTests,
@@ -47,14 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A9qp+PWQRuNy/xmv9KLM7/XAyL7Tzkyn0scpVCGngcc=";
   });
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # The path `/Library/...` isn't available in the build sandbox. The package `apple-sdk`
-    # can provide that functionality for us.
-    substituteInPlace src/modules/Makefile modules/vector-sets/Makefile tests/modules/Makefile \
-      --replace-fail '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib' \
-        '${apple-sdk.sdkroot}/usr/lib'
-  '';
-
   nativeBuildInputs = [
     pkg-config
     which
