From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qjson: fix build failure with cmake 4
Date: Thu, 16 Oct 2025 01:00:56 +0000
Message-ID: <452435.patch.07f6c622888e@nixpkgs.nixlore.dev>
In-Reply-To: <452435@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435/commits/07f6c622888edfada9b7c220316749be4c09a8a7
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CMake 4 is no longer retro compatible with versions < 3.5
- Policy CMP0053 may not be set to OLD behavior because this version of CMake
  no longer supports it.  The policy was introduced in CMake version 3.1.0,
  and use of NEW behavior is now required.
---
 pkgs/development/libraries/qjson/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/qjson/default.nix b/pkgs/development/libraries/qjson/default.nix
index 4edb927e2213..2ac2bb4ff56a 100644
--- a/pkgs/development/libraries/qjson/default.nix
+++ b/pkgs/development/libraries/qjson/default.nix
@@ -17,6 +17,19 @@ stdenv.mkDerivation rec {
     sha256 = "1f4wnxzx0qdmxzc7hqk28m0sva7z9p9xmxm6aifvjlp0ha6pmfxs";
   };
 
+  # CMake 2.8.8 is deprecated and no longer supported by CMake > 4
+  # https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.8)" \
+      "CMAKE_MINIMUM_REQUIRED(VERSION 3.10)"
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_policy(SET CMP0020 OLD)" \
+      ""
+  '';
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-register";
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ qtbase ];
   dontWrapQtApps = true;
