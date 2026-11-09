From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausaxs: 1.3.1 -> 1.3.5
Date: Mon, 09 Nov 2026 17:21:56 +0000
Message-ID: <585594.patch.f4be70d07aa6@nixpkgs.nixlore.dev>
In-Reply-To: <585594@nixpkgs.nixlore.dev>
References: <585594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585594/commits/f4be70d07aa616237dcd796c13a2e2b18c948ecc
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch | 8 ++++----
 pkgs/by-name/au/ausaxs/package.nix                 | 9 +++++++--
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch b/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch
index d46173717a31..dae84a35b05d 100644
--- a/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch
+++ b/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch
@@ -1,6 +1,6 @@
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -48,12 +48,7 @@
+@@ -50,12 +50,7 @@
  		message(FATAL_ERROR "BS.thread_pool headers not found")
  	endif()
  else()
@@ -14,7 +14,7 @@
  endif()
  
  if (POCKETFFT)
-@@ -63,13 +58,7 @@
+@@ -65,13 +60,7 @@
  			message(FATAL_ERROR "pocketfft headers not found")
  		endif()
  	else()
@@ -29,7 +29,7 @@
  	endif()
  	add_compile_definitions("POCKETFFT_AVAILABLE")
  endif()
-@@ -81,12 +70,7 @@
+@@ -83,12 +72,7 @@
  		message(FATAL_ERROR "GCEM headers not found")
  	endif()
  else()
@@ -42,4 +42,4 @@
 +	set(GCEM_INCLUDE_DIR ${CMAKE_SOURCE_DIR}/gcem/include)
  endif()
  
- set_property(
+ if (GPU_DOWNLOADER)
diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
index e895ff23fb75..1374f3a6930b 100644
--- a/pkgs/by-name/au/ausaxs/package.nix
+++ b/pkgs/by-name/au/ausaxs/package.nix
@@ -9,6 +9,7 @@
   python3,
   pkg-config,
   catch2_3,
+  miniz,
 }:
 
 let
@@ -35,13 +36,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausaxs";
-  version = "1.3.1";
+  version = "1.3.5";
 
   src = fetchFromGitHub {
     owner = "AUSAXS";
     repo = "AUSAXS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3w1bTO2qWUic/1Js4VC7YAne20JegPwCWbfChq5lzy0=";
+    hash = "sha256-RXRw1oERi6okF4kyyF5TsfWkKme9axS/AbXRoz/+TYI=";
   };
 
   patches = [ ./cmake-no-fetchcontent.patch ];
@@ -63,11 +64,13 @@ stdenv.mkDerivation (finalAttrs: {
     catch2_3
     curl
     cli11
+    miniz
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "USE_SYSTEM_CATCH" true)
     (lib.cmakeBool "USE_SYSTEM_CLI11" true)
+    (lib.cmakeBool "USE_SYSTEM_MINIZ" true)
   ];
 
   postInstall = ''
@@ -82,5 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ kyehn ];
     platforms = lib.platforms.unix;
+    # asm/sigcontext.h:81: error: ';' expected (got '__u128')
+    broken = stdenv.hostPlatform.system != "x86_64-linux";
   };
 })
