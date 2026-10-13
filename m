From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spirv-cross: allow the C++ namespace to be overridden
Date: Tue, 13 Oct 2026 16:14:43 +0000
Message-ID: <573645.patch.48b30abc8d05@nixpkgs.nixlore.dev>
In-Reply-To: <573645@nixpkgs.nixlore.dev>
References: <573645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573645/commits/48b30abc8d05dd97aee15015b5ed1ccaa28bbdee
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SPIRV-Cross is linked statically. Some applications may vendor their own
version of SPIRV-Cross, which can cause crashes due to ODR violations
and conflicting symbols. This is needed primarily by MoltenVK.
---
 pkgs/by-name/sp/spirv-cross/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-cross/package.nix b/pkgs/by-name/sp/spirv-cross/package.nix
index 8e2e91c3d527..ee7fa53a9116 100644
--- a/pkgs/by-name/sp/spirv-cross/package.nix
+++ b/pkgs/by-name/sp/spirv-cross/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   python3,
+  withSpirvCrossNamespaceOverride ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,9 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isUnix [
-    (lib.cmakeBool "SPIRV_CROSS_SHARED" true)
-  ];
+  cmakeFlags =
+    lib.optionals stdenv.hostPlatform.isUnix [
+      (lib.cmakeBool "SPIRV_CROSS_SHARED" true)
+    ]
+    ++ lib.optionals (withSpirvCrossNamespaceOverride != null) [
+      (lib.cmakeFeature "SPIRV_CROSS_NAMESPACE_OVERRIDE" withSpirvCrossNamespaceOverride)
+    ];
 
   postFixup = ''
     substituteInPlace $out/lib/pkgconfig/*.pc \
