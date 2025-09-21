From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tt-metal: prepare for ttnn
Date: Sun, 21 Sep 2025 00:32:14 +0000
Message-ID: <444813.patch.77d54055f692@nixpkgs.nixlore.dev>
In-Reply-To: <444813@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813/commits/77d54055f6926e9d195df70d1166ef14d9872f0e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index e3bd0cb73278..1554c3647ce3 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZIUjZLifRVmpWpG8Ty+I+pwgpIf5r9gJkI8ULTau4OE=";
   };
 
+  outputs = [
+    "out"
+    "build"
+  ];
+
   cpm = fetchurl {
     url = "https://github.com/cpm-cmake/CPM.cmake/releases/download/v0.40.2/CPM.cmake";
     hash = "sha256-yM3DLAOBZTjOInge1ylk3IZLKjSjENO3EEgSpcotg10=";
@@ -52,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
     (lib.cmakeFeature "VERSION_NUMERIC" finalAttrs.version)
     (lib.cmakeBool "ENABLE_TRACY" true)
+    (lib.cmakeBool "WITH_PYTHON_BINDINGS" true)
+    (lib.cmakeBool "TT_UNITY_BUILDS" true)
+    (lib.cmakeBool "TT_INSTALL" true)
     (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
@@ -69,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ../build/_deps/tt-logger-src/include/tt-logger $out/include/tt-logger
   '';
 
+  postInstall = ''
+    cp -r ../build $build
+  '';
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
