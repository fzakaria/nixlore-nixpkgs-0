From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srsran: 25.10 -> 26.10
Date: Wed, 18 Nov 2026 20:58:37 +0000
Message-ID: <590069.patch.b3747b221aed@nixpkgs.nixlore.dev>
In-Reply-To: <590069@nixpkgs.nixlore.dev>
References: <590069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590069/commits/b3747b221aed4b9bfe3804a5186c5d5fc7b22fb9
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srsran/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sr/srsran/package.nix b/pkgs/by-name/sr/srsran/package.nix
index f6e24eee669a..96ffcd8222e4 100644
--- a/pkgs/by-name/sr/srsran/package.nix
+++ b/pkgs/by-name/sr/srsran/package.nix
@@ -23,14 +23,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "srsran";
-  version = "25_10";
+  version = "26.10";
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "srsran";
     repo = "srsRAN_4G";
     tag = "release_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    sha256 = "sha256-DwQ4u17m8D5RqX3OIYSyeE5+51sLah1qchRcwlX5i0A=";
+    sha256 = "sha256-1Bd4vtdOSZFsZ7isVQ+u19u+CoGeAV7ZmMwH8INKaxw=";
   };
 
   outputs = [
@@ -56,17 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     zeromq
   ];
 
-  # boost 1.89 removed the boost_system stub library
-  postPatch = ''
-    substituteInPlace cmake/modules/FindUHD.cmake --replace-fail \
-      'set(CMAKE_REQUIRED_LIBRARIES uhd boost_program_options boost_system)' \
-      'set(CMAKE_REQUIRED_LIBRARIES uhd boost_program_options)'
-    substituteInPlace lib/src/phy/rf/CMakeLists.txt --replace-fail \
-      '/usr/lib/x86_64-linux-gnu/libboost_system.so' ""
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'list(APPEND BOOST_REQUIRED_COMPONENTS "system")' ""
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_WERROR" false)
     # The headers provided by UHD 4.10 use features introduced in C++17, and
