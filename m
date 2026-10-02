From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaka-packager: pin abseil-cpp to 202601
Date: Fri, 02 Oct 2026 05:28:23 +0000
Message-ID: <569302.patch.314ca453d2c4@nixpkgs.nixlore.dev>
In-Reply-To: <569302@nixpkgs.nixlore.dev>
References: <569302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569302/commits/314ca453d2c4e901e987dc26f1ae107258256f91
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abseil-cpp was bumped to 202608 in #559122. shaka-packager broke as it
builds with `-Werror` while using functions which were deprecated by the
abseil-cpp update [1]. Unbreak shaka-packager by pinning abseil-cpp to
the 202601 branch used by upstream [2].

[1]: https://hydra.nixos.org/build/347275661
[2]: https://github.com/shaka-project/shaka-packager/tree/v3.9.3/packager/third_party/abseil-cpp
---
 pkgs/by-name/sh/shaka-packager/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shaka-packager/package.nix b/pkgs/by-name/sh/shaka-packager/package.nix
index f23ff56a42ac..4acd7d5526c1 100644
--- a/pkgs/by-name/sh/shaka-packager/package.nix
+++ b/pkgs/by-name/sh/shaka-packager/package.nix
@@ -7,7 +7,7 @@
   ninja,
   python3,
   nix-update-script,
-  abseil-cpp,
+  abseil-cpp_202601,
   curl,
   gtest,
   nlohmann_json,
@@ -20,6 +20,14 @@
   zlib,
 }:
 
+let
+  # abseil-cpp should be pinned to the branch used by upstream:
+  # https://github.com/shaka-project/shaka-packager/tree/main/packager/third_party/abseil-cpp
+  abseil-cpp' = abseil-cpp_202601;
+  protobuf' = protobuf.override {
+    abseil-cpp = abseil-cpp';
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shaka-packager";
   version = "3.9.3";
@@ -43,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       # pssh_box.py.
       ps.protobuf
     ]))
-    abseil-cpp
+    abseil-cpp'
     curl
     gtest
     nlohmann_json
@@ -52,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libwebm
     mbedtls
     mimalloc
-    protobuf
+    protobuf'
     zlib
   ];
 
