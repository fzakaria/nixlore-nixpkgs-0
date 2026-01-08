From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] abseil-cpp: add winpthreads on MinGW
Date: Thu, 08 Jan 2026 16:06:55 +0000
Message-ID: <478115.patch.0b232b1107a5@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/0b232b1107a508b45169301c7decdcd3baff8497
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add windows.pthreads to provide pthread.h
Refs: MSYS2 mingw-w64-abseil-cpp.
---
 pkgs/by-name/ab/abseil-cpp/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ab/abseil-cpp/package.nix b/pkgs/by-name/ab/abseil-cpp/package.nix
index a264041af441..b9860faf4113 100644
--- a/pkgs/by-name/ab/abseil-cpp/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   gtest,
+  windows,
   static ? stdenv.hostPlatform.isStatic,
   cxxStandard ? null,
 }:
@@ -32,7 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ gtest ];
+  buildInputs = [
+    gtest
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # Abseil uses pthread APIs on MinGW (see thread_identity.cc), so provide
+    # winpthreads headers/libs.
+    windows.pthreads
+  ];
 
   meta = {
     description = "Open-source collection of C++ code designed to augment the C++ standard library";
