From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/82] sentry-cli: update for building with Swift Build
Date: Wed, 14 Oct 2026 12:58:25 +0000
Message-ID: <574002.patch.fe9b4589e9dc@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/fe9b4589e9dc807daca057081a4acfb4fdb44670
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sentry-cli/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sentry-cli/package.nix b/pkgs/by-name/se/sentry-cli/package.nix
index 272a19a37941..ce923a9aafa6 100644
--- a/pkgs/by-name/se/sentry-cli/package.nix
+++ b/pkgs/by-name/se/sentry-cli/package.nix
@@ -32,9 +32,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch =
+    # Swift propagates the 27.0 SDK, which requires a newer deployment target.
+    # SwiftPM uses Swift Build, which uses a different folder hierarchy for its build artifacts and naming convention
+    # for compiled object files.
+    ''
+      substituteInPlace apple-catalog-parsing/build.rs \
+        --replace-fail 'apple-macosx10.12' 'apple-macosx${stdenv.hostPlatform.darwinMinVersion}' \
+        --replace-fail 'swift-scratch/release' 'swift-scratch/out' \
+        --replace-fail 'AssetCatalogParser.build' 'Intermediates.noindex/AssetCatalogParser.build/Release/AssetCatalogParser-t.build/Objects-normal/${stdenv.hostPlatform.swift.arch}' \
+        --replace-fail 'ObjcSupport.build' 'Intermediates.noindex/AssetCatalogParser.build/Release/ObjcSupport-t.build/Objects-normal/${stdenv.hostPlatform.swift.arch}' \
+        --replace-fail '.m.o' '.o' \
+        --replace-fail '.swift.o' '.o'
+    ''
     # The version of libgit2-sys used by sentry-cli doesn’t support the version of libgit2 packaged in Nixpkgs,
     # but it works, so use it anyway. This can be dropped once sentry-cli updates its dependencies.
-    ''
+    + ''
       substituteInPlace ../sentry-*-vendor/source-registry-0/libgit2-sys-*/build.rs \
         --replace-fail '"1.7.2".."1.8.0"' '"1.7.2"..="${lib.getVersion libgit2}"'
     '';
