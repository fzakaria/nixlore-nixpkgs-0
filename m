From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] protoc-gen-swift: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:44 +0000
Message-ID: <557896.patch.f5b380c3f4b3@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/f5b380c3f4b356c78636b29ef4793221ef171cf6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The new Swift packaging no longer requires using a custom stdenv; and
- It also no longer requires special handling of libdispatch or manually
  adding Foundation to `buildInputs`. Both are bundled in the toolchain.
---
 pkgs/by-name/pr/protoc-gen-swift/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
index cecaf3f3844a..39a5dc46f8a3 100644
--- a/pkgs/by-name/pr/protoc-gen-swift/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-swift/package.nix
@@ -1,14 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  swiftPackages,
   swift,
   swiftpm,
   nix-update-script,
+  stdenv,
 }:
-let
-  stdenv = swiftPackages.stdenv;
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "protoc-gen-swift";
   version = "1.34.1";
@@ -26,19 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     swiftpm
   ];
 
-  # Not needed for darwin, as `apple-sdk` is implicit and part of the stdenv
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    swiftPackages.Foundation
-    swiftPackages.Dispatch
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    # swiftpm fails to found libdispatch.so on Linux
-    LD_LIBRARY_PATH = lib.makeLibraryPath [
-      swiftPackages.Dispatch
-    ];
-  };
-
   installPhase = ''
     runHook preInstall
     install -Dm755 .build/release/protoc-gen-swift $out/bin/protoc-gen-swift
