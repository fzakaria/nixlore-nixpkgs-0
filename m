From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] age-plugin-se: switch to fetchSwiftPMDeps
Date: Sun, 30 Aug 2026 03:43:27 +0000
Message-ID: <557896.patch.0c5005508e94@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/0c5005508e9485d88d8461ea52ae36b45a8b2cf1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way age-plugin-se attempts to vendor Swift Crypto doesn’t work on
Linux after switching to Swift 6.2.4. Using fetchSwiftPMDeps does work,
so just use it. This simplifies the dependency vendoring logic.
---
 pkgs/by-name/ag/age-plugin-se/package.nix | 34 +++--------------------
 1 file changed, 4 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
index 8022834d8b60..2e0261adfa32 100644
--- a/pkgs/by-name/ag/age-plugin-se/package.nix
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   llvmPackages,
   swiftPackages,
+  fetchSwiftPMDeps,
   swift,
   swiftpm,
   nix-update-script,
@@ -26,38 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
     swiftpm
   ];
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    # Can't find libdispatch without this on NixOS. (swift 5.8)
-    LD_LIBRARY_PATH = "${swiftPackages.Dispatch}/lib";
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-rGPaSlNmW4zn2bBhu3LnJvPUWBQhAfFmHnNFm9jKR+8=";
   };
 
-  postPatch =
-    let
-      swift-crypto = fetchFromGitHub {
-        owner = "apple";
-        repo = "swift-crypto";
-        tag = "3.7.1";
-        hash = "sha256-zxmHxTryAezgqU5qjXlFFThJlfUsPxb1KRBan4DSm9A=";
-      };
-    in
-    ''
-      ${lib.optionalString (lib.versionAtLeast swift.version "6") ''
-        echo "age-plugin-se still applies patch-package-swift-legacy; remove or revisit this patch now that nixpkgs Swift is 6+."
-        exit 1
-      ''}
-      make patch-package-swift-legacy
-      ln -s ${swift-crypto} swift-crypto
-      substituteInPlace Package.swift --replace-fail 'url: "https://github.com/apple/swift-crypto.git"' 'path: "./swift-crypto"), //'
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        # Swift 5.10.1's corelibs Foundation lacks Date.ISO8601Format().
-        # Remove this substitution once the upstream fallback is released:
-        # https://github.com/remko/age-plugin-se/issues/20
-        substituteInPlace Sources/Plugin.swift --replace-fail \
-          'let createdAt = now.ISO8601Format()' \
-          'let createdAt = ISO8601DateFormatter().string(from: now)'
-      ''}
-    '';
-
   makeFlags = [
     "PREFIX=$(out)"
     "RELEASE=1"
