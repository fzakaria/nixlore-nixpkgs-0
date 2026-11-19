From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eternity: 4.05.04 -> 4.06.00
Date: Thu, 19 Nov 2026 10:18:04 +0000
Message-ID: <590321.patch.98bced385c9b@nixpkgs.nixlore.dev>
In-Reply-To: <590321@nixpkgs.nixlore.dev>
References: <590321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590321/commits/98bced385c9be78ef52be697d4946b25b4a589df
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/et/eternity/package.nix | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/et/eternity/package.nix b/pkgs/by-name/et/eternity/package.nix
index 03df7f493a34..3e633b7d015b 100644
--- a/pkgs/by-name/et/eternity/package.nix
+++ b/pkgs/by-name/et/eternity/package.nix
@@ -13,31 +13,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eternity-engine";
-  version = "4.05.04";
+  version = "4.06.00";
   src = fetchFromGitHub {
     owner = "team-eternity";
     repo = "eternity";
     tag = finalAttrs.version;
-    hash = "sha256-uUQYTI6qDMMtL0Zc82wr3hOPayvAj5kH8CuexAKFE6I=";
+    hash = "sha256-+pk61n5xpWwx1+zFtfx0lfJ4T2woXWCIWSZkgwJmXuE=";
     fetchSubmodules = true;
   };
 
   postPatch =
-    # CMake 4 compatibility
+    # Fix the paths in the installed libADLMIDI pkg-config file
     ''
-      substituteInPlace acsvm/CMakeLists.txt \
-        --replace-fail 'cmake_minimum_required(VERSION 2.6)' 'cmake_minimum_required(VERSION 3.10)'
-
-      substituteInPlace zlib/CMakeLists.txt \
-        --replace-fail 'cmake_minimum_required(VERSION 2.4.4)' 'cmake_minimum_required(VERSION 3.10)'
-
-      substituteInPlace snes_spc/CMakeLists.txt \
-        --replace-fail 'CMAKE_MINIMUM_REQUIRED (VERSION 2.4)' 'cmake_minimum_required(VERSION 3.10)'
-
-      substituteInPlace libpng/CMakeLists.txt \
-        --replace-fail 'cmake_minimum_required(VERSION 3.1)' 'cmake_minimum_required(VERSION 3.10)' \
-        --replace-fail 'cmake_policy(VERSION 3.1)' 'cmake_policy(VERSION 3.10)'
-
       substituteInPlace adlmidi/libADLMIDI.pc.in \
         --replace-fail 'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
         --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' 'libdir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
