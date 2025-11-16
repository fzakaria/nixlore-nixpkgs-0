From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livekit-libwebrtc: 125-unstable-2025-03-24 -> 125-unstable-2025-07-25
Date: Sun, 16 Nov 2025 13:22:25 +0000
Message-ID: <462229.patch.31a950eac323@nixpkgs.nixlore.dev>
In-Reply-To: <462229@nixpkgs.nixlore.dev>
References: <462229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462229/commits/31a950eac323c15e15c06d36cb7c89aa07b4f939
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/webrtc-sdk/webrtc/compare/7ec4c03bff7f7ce117dc9100f081d031d946d995...db3ba7af86dd6d48174ed35387d11c0794f1a21b
---
 .../0002-disable-narrowing-const-reference.patch | 13 -------------
 pkgs/by-name/li/livekit-libwebrtc/package.nix    | 16 +---------------
 pkgs/by-name/li/livekit-libwebrtc/sources.json   |  8 ++++----
 3 files changed, 5 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/li/livekit-libwebrtc/0002-disable-narrowing-const-reference.patch

diff --git a/pkgs/by-name/li/livekit-libwebrtc/0002-disable-narrowing-const-reference.patch b/pkgs/by-name/li/livekit-libwebrtc/0002-disable-narrowing-const-reference.patch
deleted file mode 100644
index fc7c615cdaca..000000000000
--- a/pkgs/by-name/li/livekit-libwebrtc/0002-disable-narrowing-const-reference.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/BUILD.gn b/BUILD.gn
-index 598bbbcb72..62c6c5a187 100644
---- a/BUILD.gn
-+++ b/BUILD.gn
-@@ -138,7 +138,7 @@ config("library_impl_config") {
- # target_defaults and direct_dependent_settings.
- config("common_inherited_config") {
-   defines = []
--  cflags = [ "-fvisibility=default" ]
-+  cflags = [ "-fvisibility=default", "-Wno-error=c++11-narrowing-const-reference" ]
-   ldflags = [ "-lavutil", "-lavformat", "-lavcodec" ]
- 
-   if (rtc_dlog_always_on) {
diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
index 0e5ac251f0bb..3230cd92ad80 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/package.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/package.nix
@@ -69,7 +69,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "livekit-libwebrtc";
-  version = "125-unstable-2025-03-24";
+  version = "125-unstable-2025-07-25";
 
   gclientDeps = gclient2nix.importGclientDeps ./sources.json;
   sourceRoot = "src";
@@ -100,20 +100,6 @@ stdenv.mkDerivation {
     })
     # Required for dynamically linking to ffmpeg libraries and exposing symbols
     ./0001-shared-libraries.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./0002-disable-narrowing-const-reference.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # GCC does not support C11 _Generic in C++ mode. Fixes boringssl build with GCC
-    (fetchpatch {
-      name = "fix-gcc-c11-generic-boringssl";
-
-      url = "https://github.com/google/boringssl/commit/c70190368c7040c37c1d655f0690bcde2b109a0d.patch";
-      hash = "sha256-xkmYulDOw5Ny5LOCl7rsheZSFbSF6md2NkZ3+azjFQk=";
-      stripLen = 1;
-      extraPrefix = "third_party/boringssl/src/";
-    })
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/li/livekit-libwebrtc/sources.json b/pkgs/by-name/li/livekit-libwebrtc/sources.json
index cef0d71b0d84..9f9f522a85b2 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/sources.json
+++ b/pkgs/by-name/li/livekit-libwebrtc/sources.json
@@ -1,10 +1,10 @@
 {
     "src": {
         "args": {
-            "hash": "sha256-LUncFGXaYVUrBdWD1Xx3MZe5GzmjJuJtDebAMb8jass=",
+            "hash": "sha256-zSWjPxcrvLpi+zaJ+GReG3YsjPKqxBdkKfe8Gj/O0dA=",
             "owner": "webrtc-sdk",
             "repo": "webrtc",
-            "rev": "7ec4c03bff7f7ce117dc9100f081d031d946d995"
+            "rev": "db3ba7af86dd6d48174ed35387d11c0794f1a21b"
         },
         "fetcher": "fetchFromGitHub"
     },
@@ -51,8 +51,8 @@
     },
     "src/third_party/boringssl/src": {
         "args": {
-            "hash": "sha256-baa6L6h1zVBHen/YFVtF+9fhYWC4ZGbMUSO8L1VNFjw=",
-            "rev": "f94f3ed3965ea033001fb9ae006084eee408b861",
+            "hash": "sha256-Ln6rnbn2hwszst24E/6EpP2C3Scoppe7wvVKFtxuPjQ=",
+            "rev": "12391e648d3c6f04a718721568cc89208b780654",
             "url": "https://boringssl.googlesource.com/boringssl.git"
         },
         "fetcher": "fetchFromGitiles"
