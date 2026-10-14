From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets.lix_2_95.lix: drop unsupported option mimalloc
Date: Wed, 14 Oct 2026 08:50:37 +0000
Message-ID: <573942.patch.8d8ca25b2e7e@nixpkgs.nixlore.dev>
In-Reply-To: <573942@nixpkgs.nixlore.dev>
References: <573942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573942/commits/8d8ca25b2e7e4abf835f0140183bb659b2d2757e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson errors on unknown options, and the mimalloc option has only been
introduced in Lix 2.96.
---
 pkgs/tools/package-management/lix/common-lix.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index eab5e82878b5..084a511858a9 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -21,6 +21,9 @@ assert lib.assertMsg (
 assert lib.assertMsg (
   lib.versionAtLeast version "2.92" -> cargoDeps != null
 ) "`cargoDeps` must be set for Lix ≥ 2.92";
+assert lib.assertMsg (
+  lib.versionOlder version "2.96" -> !useMimalloc
+) "`useMimalloc` is only supported on Lix >= 2.96";
 
 {
   stdenv,
@@ -393,11 +396,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "enable-tests" true)
     (lib.mesonBool "enable-docs" enableDocumentation)
     (lib.mesonEnable "internal-api-docs" enableDocumentation)
-    (lib.mesonEnable "mimalloc" useMimalloc)
     (lib.mesonBool "enable-embedded-sandbox-shell" (
       stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isStatic
     ))
   ]
+  ++ lib.optionals (lib.versionAtLeast version "2.96") [
+    (lib.mesonEnable "mimalloc" useMimalloc)
+  ]
   ++ lib.optionals (lib.versionAtLeast version "2.95") [
     (lib.mesonBool "enable-contrib-plugins" withPlugins)
   ]
