From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] magnum-integration: use updated dartsim
Date: Wed, 04 Nov 2026 13:26:56 +0000
Message-ID: <583190.patch.ce84fe75b116@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/ce84fe75b11621df85178c50ef40044d17e3731f
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: https://github.com/NixOS/nixpkgs/pull/582140
---
 pkgs/by-name/ma/magnum-integration/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/magnum-integration/package.nix b/pkgs/by-name/ma/magnum-integration/package.nix
index 7c6b413aad8c..fb20ef4f9b13 100644
--- a/pkgs/by-name/ma/magnum-integration/package.nix
+++ b/pkgs/by-name/ma/magnum-integration/package.nix
@@ -29,19 +29,11 @@ let
     })
   ];
 
-  # Override dartsim to build with C++17 to avoid C++20 deprecation errors
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/581945 lands
-  dartsimC17 = dartsim.overrideAttrs (old: {
-    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
-      "-DCMAKE_CXX_STANDARD=17"
-      "-DCMAKE_CXX_STANDARD_REQUIRED=ON"
-    ];
-  });
 in
 
 stdenv.mkDerivation (_finalAttrs: {
   pname = "magnum-integration";
-  version = "0.0.0";
+  version = "2020.06-unstable-2026-10-07";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -62,7 +54,7 @@ stdenv.mkDerivation (_finalAttrs: {
     magnumWithPlugins
   ]
   ++ lib.optional withBulletIntegration bullet
-  ++ lib.optional withDartIntegration dartsimC17
+  ++ lib.optional withDartIntegration dartsim
   ++ lib.optional withEigenIntegration eigen
   ++ lib.optional withGlmIntegration glm
   ++ lib.optional withImguiIntegration imgui
@@ -84,7 +76,7 @@ stdenv.mkDerivation (_finalAttrs: {
   meta = with lib; {
     description = "Integration libraries for the Magnum C++11 graphics engine";
     homepage = "https://github.com/mosra/magnum-integration";
-    license = licenses.bsd2;
+    license = licenses.mit;
     maintainers = with maintainers; [ arntanguy ];
     platforms = platforms.all;
   };
