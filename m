From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaghettikart: 0.9.9.1-unstable-2025-11-14 -> 0.9.9.1-unstable-2025-12-23
Date: Sun, 21 Dec 2025 19:37:42 +0000
Message-ID: <473067.patch.ddb30a67818f@nixpkgs.nixlore.dev>
In-Reply-To: <473067@nixpkgs.nixlore.dev>
References: <473067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473067/commits/ddb30a67818fd2aeeb9c58cee23e83e2195d7be3
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spaghettikart/package.nix  | 26 +++++++++++++++++++---
 pkgs/by-name/sp/spaghettikart/semver.patch | 13 +++++++++++
 2 files changed, 36 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/sp/spaghettikart/semver.patch

diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
index 28d6e21d114f..d1a61649a1a5 100644
--- a/pkgs/by-name/sp/spaghettikart/package.nix
+++ b/pkgs/by-name/sp/spaghettikart/package.nix
@@ -25,6 +25,7 @@
   SDL2_net,
   spdlog,
   tinyxml-2,
+  tomlplusplus,
   zenity,
   sdl_gamecontrollerdb,
   spaghettikart,
@@ -68,6 +69,12 @@ let
     hash = "sha256-jRPwO1Vub0cH12YMlME6kd8zGzKmcfIrIJZYpQJeOks=";
   };
 
+  semver = fetchurl {
+    name = "semver.hpp";
+    url = "https://raw.githubusercontent.com/Neargye/semver/refs/tags/v1.0.0-rc/include/semver.hpp";
+    hash = "sha256-rywMUxJNx/UsWKcgXkWK0++6wvYc5Vrd+cj5QzigQYI=";
+  };
+
   stb_impl = writeTextFile {
     name = "stb_impl.c";
     text = ''
@@ -117,13 +124,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spaghettikart";
-  version = "0.9.9.1-unstable-2025-11-14";
+  version = "0.9.9.1-unstable-2025-12-23";
 
   src = fetchFromGitHub {
     owner = "HarbourMasters";
     repo = "SpaghettiKart";
-    rev = "fffd3f7fe92c6eb45b68c0ca522066bf9c54abb2";
-    hash = "sha256-cYFNkVPthqTGT3YiK2MxepAzfVpV8/o2xnZ/zrmmZog=";
+    rev = "b0582b5c32914a815fe6a2ffc41f3eb9c24a3a2b";
+    hash = "sha256-TTsW49jo8yNxuL5GFStiQRWOBw/X8Pt2hMKmDZPpEVI=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
@@ -160,6 +167,9 @@ stdenv.mkDerivation (finalAttrs: {
       };
       tinyxml2_src = srcOnly tinyxml-2;
     })
+
+    # Can't fetch in the sandbox
+    ./semver.patch
   ];
 
   # Recent builds enabled LTO which won't build with nix
@@ -185,6 +195,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_net
     spdlog
     tinyxml-2
+    tomlplusplus
     zenity
   ];
 
@@ -197,6 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_STORMLIB" "${stormlib'}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_THREADPOOL" "${thread_pool}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TINYXML2" "${tinyxml-2}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_TOMLPLUSPLUS" "${tomlplusplus.src}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_YAML-CPP" "${yaml-patched}")
   ];
 
@@ -211,6 +223,12 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${stb_impl} ./stb/${stb_impl.name}
     substituteInPlace libultraship/cmake/dependencies/common.cmake \
       --replace-fail "\''${STB_DIR}" "$(readlink -f ./stb)"
+
+    mkdir semver
+    cp ${semver} ./semver/semver.hpp
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${SEMVER_DIR}" "$(readlink -f ./semver)"
+
   '';
 
   postPatch = ''
@@ -232,6 +250,7 @@ stdenv.mkDerivation (finalAttrs: {
     installBin Spaghettify
     mkdir -p $out/share/spaghettikart
     cp -r ../yamls $out/share/spaghettikart/
+    cp -r ../meta $out/share/spaghettikart/
     install -Dm644 -t $out/share/spaghettikart {spaghetti.o2r,config.yml,gamecontrollerdb.txt}
     install -Dm644 ../icon.png $out/share/pixmaps/spaghettikart.png
     install -Dm644 -t $out/share/licenses/spaghettikart/libgfxd ${libgfxd}/LICENSE
@@ -249,6 +268,7 @@ stdenv.mkDerivation (finalAttrs: {
       --run "ln -sf $out/share/spaghettikart/spaghetti.o2r ~/.local/share/spaghettikart/spaghetti.o2r" \
       --run "ln -sf $out/share/spaghettikart/config.yml ~/.local/share/spaghettikart/config.yml" \
       --run "ln -sfT $out/share/spaghettikart/yamls ~/.local/share/spaghettikart/yamls" \
+      --run "ln -sfT $out/share/spaghettikart/meta ~/.local/share/spaghettikart/meta" \
       --run "ln -sf $out/share/spaghettikart/gamecontrollerdb.txt ~/.local/share/spaghettikart/gamecontrollerdb.txt" \
       --run 'cd ~/.local/share/spaghettikart'
   '';
diff --git a/pkgs/by-name/sp/spaghettikart/semver.patch b/pkgs/by-name/sp/spaghettikart/semver.patch
new file mode 100644
index 000000000000..8237b5ab9a31
--- /dev/null
+++ b/pkgs/by-name/sp/spaghettikart/semver.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index c4870b59b..c62c89559 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -353,8 +353,6 @@ file(DOWNLOAD "https://raw.githubusercontent.com/DLTcollab/sse2neon/refs/heads/m
+ include_directories(${SSE2NEON_DIR})
+ 
+ #================== SEMVER ===================
+-set(SEMVER_DIR ${CMAKE_BINARY_DIR}/_deps/semver)
+-file(DOWNLOAD "https://raw.githubusercontent.com/Neargye/semver/refs/tags/v1.0.0-rc/include/semver.hpp" "${SEMVER_DIR}/semver.hpp")
+ 
+ include_directories(${SEMVER_DIR})
+ 
