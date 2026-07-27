From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart-source: apply upstream patches for gcc 16
Date: Mon, 27 Jul 2026 21:07:34 +0000
Message-ID: <546436.patch.241b93d01a1c@nixpkgs.nixlore.dev>
In-Reply-To: <546436@nixpkgs.nixlore.dev>
References: <546436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546436/commits/241b93d01a1cc757a294bfa6a68e8256e6cd5e60
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 triggers various build warnings (made errors by -Werror) in the
Dart SDK. These have been fixed upstream, either by correcting the
problematic code or silencing the relevant warnings. Until they have
been released, we fetch the patches here. Two of the patches will be
included in Dart 3.13, and another is in Dart 3.14.
---
 .../compilers/dart/source/default.nix         | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 6e7d9d3614e2..d549dec07afc 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -7,6 +7,7 @@
   dart-bin,
   debug ? false,
   fetchurl,
+  fetchpatch,
   gn,
   gitMinimal,
   gitSetupHook,
@@ -144,6 +145,28 @@ dart-bin.overrideAttrs (oldAttrs: {
     ./gcc13.patch
     ./zlib-not-found.patch
     ./custom-flags.patch
+
+    # GCC 16 triggers various build warnings (made errors by -Werror) in the
+    # Dart SDK. These have been fixed upstream, either by correcting the
+    # problematic code or silencing the relevant warnings. Until they have
+    # been released, we fetch the patches here.
+    # Remove when upgrading to Dart 3.13:
+    (fetchpatch {
+      name = "dart-fix-gcc-build.patch";
+      url = "https://github.com/dart-lang/sdk/commit/b2911c0bf1dab671ee4008e05b0d71441a522d84.patch";
+      hash = "sha256-RuS4NuOofg0VjhkwN2oFE1iYjMnCdFtoNZnZLzCDJaU=";
+    })
+    (fetchpatch {
+      name = "dart-fix-gcc16-build.patch";
+      url = "https://github.com/dart-lang/sdk/commit/2f2a523818bf64e23657d1bf9da901d7f58c67aa.patch";
+      hash = "sha256-NQd9YcaFKUXDcG2IdBSTnkJAIqs+3/ahN82gWPnOeQo=";
+    })
+    # Remove when upgrading to Dart 3.14:
+    (fetchpatch {
+      name = "dart-ignore-binaryen-warnings.patch";
+      url = "https://github.com/dart-lang/sdk/commit/963b46dfebad01cab9e063fc8b508df227154a31.patch";
+      hash = "sha256-+JY97WFq+UWNoGikXfHIPxBwPdCWV1HYHjhi9pzqVCo=";
+    })
   ]
   ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
     ./unbundle.patch
