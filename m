From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftshader: fix build with GCC 15
Date: Wed, 11 Nov 2026 15:48:54 +0000
Message-ID: <586783.patch.a5e3770c4d4b@nixpkgs.nixlore.dev>
In-Reply-To: <586783@nixpkgs.nixlore.dev>
References: <586783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586783/commits/a5e3770c4d4ba8b902a1ceb51256c175f2c00b23
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled glslang uses `uint32_t` in `SpvBuilder.h` without including `<cstdint>`, which newer libstdc++ no longer pulls in transitively. glslang is only built for the unit tests (`SWIFTSHADER_BUILD_TESTS`), which this package does not run.

Disable the tests, so glslang is not built.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/sw/swiftshader/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swiftshader/package.nix b/pkgs/by-name/sw/swiftshader/package.nix
index 2add2ab01753..0e1a1b888c24 100644
--- a/pkgs/by-name/sw/swiftshader/package.nix
+++ b/pkgs/by-name/sw/swiftshader/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation {
       --replace-fail  "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.5)"
   '';
 
+  cmakeFlags = [ (lib.cmakeBool "SWIFTSHADER_BUILD_TESTS" false) ];
+
   nativeBuildInputs = [
     cmake
     python3
