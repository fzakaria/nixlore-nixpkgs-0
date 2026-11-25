From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: 1.5.7 -> 1.6.0
Date: Wed, 25 Nov 2026 13:36:33 +0000
Message-ID: <593070.patch.27dedf02ad35@nixpkgs.nixlore.dev>
In-Reply-To: <593070@nixpkgs.nixlore.dev>
References: <593070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593070/commits/27dedf02ad359ad6fc92d498b14f05749187d93a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/meta/zstd/releases/tag/v1.6.0
diff: https://github.com/meta/zstd/compare/v1.5.7...v1.6.0

Fixes: CVE-2026-124851

(cherry picked from commit b662f702a44e5f570a1fe74540e4a4d6bedaed87)
---
 pkgs/tools/compression/zstd/default.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 60f7355ec3bb..b0d68a50d9f2 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zstd";
-  version = "1.5.7";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "zstd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
+    hash = "sha256-bzIcrgp7uYeJ+LEv6Nb9Nd41jGfJvUvDZ0nxQBu5Tvo=";
   };
 
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
@@ -45,22 +45,13 @@ stdenv.mkDerivation (finalAttrs: {
     # This patches makes sure we do not attempt to use the MD5 implementation
     # of the host platform when running the tests
     ./playtests-darwin.patch
-
-    # Pull missing manpages update:
-    #   https://github.com/facebook/zstd/pull/4302
-    # TODO: remove with 1.5.8 release
-    (fetchpatch {
-      name = "man-fix.patch";
-      url = "https://github.com/facebook/zstd/commit/6af3842118ea5325480b403213b2a9fbed3d3d74.patch";
-      hash = "sha256-i+iv+owUXbKU3UtZBsjfj86kFB3TDlpcVDNsDX8dyZE=";
-    })
   ];
 
   postPatch = lib.optionalString (!static) ''
-    substituteInPlace build/cmake/CMakeLists.txt \
-      --replace 'message(SEND_ERROR "You need to build static library to build tests")' ""
+    substituteInPlace build/cmake/CMakeModules/ZstdBuild.cmake \
+      --replace-fail 'message(SEND_ERROR "Static library required to build test suite")' ""
     substituteInPlace build/cmake/tests/CMakeLists.txt \
-      --replace 'libzstd_static' 'libzstd_shared'
+      --replace-fail 'libzstd_static' 'libzstd_shared'
     sed -i \
       "1aexport ${lib.optionalString stdenv.hostPlatform.isDarwin "DY"}LD_LIBRARY_PATH=$PWD/build_/lib" \
       tests/playTests.sh
