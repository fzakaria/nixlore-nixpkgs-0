From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] mozjpeg: fix static builds
Date: Mon, 16 Nov 2026 14:53:43 +0000
Message-ID: <589054.patch.031145417093@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/0311454170932dd4e249a643f0592d0c926816ed
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `ENABLE_SHARED` and `ENABLE_STATIC` based on the host platform
instead of hardcoding the latter to false. I confirmed that PNG support
still works in the static build of cjpeg.
---
 pkgs/by-name/mo/mozjpeg/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mozjpeg/package.nix b/pkgs/by-name/mo/mozjpeg/package.nix
index 7db981dfee85..d0f043b3291b 100644
--- a/pkgs/by-name/mo/mozjpeg/package.nix
+++ b/pkgs/by-name/mo/mozjpeg/package.nix
@@ -22,10 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     # Fix the build with CMake 4
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-    "-DENABLE_STATIC=NO"
-    "-DPNG_SUPPORTED=TRUE"
-  ]; # See https://github.com/mozilla/mozjpeg/issues/351
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (lib.cmakeBool "ENABLE_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ENABLE_STATIC" stdenv.hostPlatform.isStatic)
+    # See https://github.com/mozilla/mozjpeg/issues/351
+    (lib.cmakeBool "PNG_SUPPORTED" true)
+  ];
 
   nativeBuildInputs = [
     cmake
