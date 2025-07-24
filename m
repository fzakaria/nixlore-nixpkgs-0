From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plutosvg: Add cmake tester
Date: Thu, 24 Jul 2025 15:49:05 +0000
Message-ID: <428096.patch.6f6cc673b8d8@nixpkgs.nixlore.dev>
In-Reply-To: <428096@nixpkgs.nixlore.dev>
References: <428096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428096/commits/6f6cc673b8d8bfdd4240836ba2ec0612259384a6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plutosvg/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
index c702483f2927..b2f9bd0f5aab 100644
--- a/pkgs/by-name/pl/plutosvg/package.nix
+++ b/pkgs/by-name/pl/plutosvg/package.nix
@@ -9,6 +9,8 @@
   cmake,
   ninja,
   plutovg,
+  enableFreetype ? false,
+  freetype,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "plutosvg";
@@ -41,13 +43,25 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     validatePkgConfig
   ];
+
   propagatedBuildInputs = [
     plutovg
-  ];
+  ]
+  ++ lib.optional enableFreetype freetype;
 
-  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic)) ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "PLUTOSVG_ENABLE_FREETYPE" enableFreetype)
+  ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+      moduleNames = [ "plutosvg" ];
+      versionCheck = true;
+    };
+  };
 
   passthru.updateScript = nix-update-script { };
 
