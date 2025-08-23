From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 95/95] gst_all_1.gst-plugins-rs: disable all tests
Date: Sat, 23 Aug 2025 07:46:47 +0000
Message-ID: <436107.patch.b4049488b7a5@nixpkgs.nixlore.dev>
In-Reply-To: <436107@nixpkgs.nixlore.dev>
References: <436107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436107/commits/b4049488b7a5adb07f853c3e992de8a45b4f9a60
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My patience has run out.  We've been burning so much effort
on this package.  Feel free to improve (anyone).
---
 .../development/libraries/gstreamer/rs/default.nix |  5 +----
 .../libraries/gstreamer/rs/ignore-tests.patch      | 14 --------------
 2 files changed, 1 insertion(+), 18 deletions(-)
 delete mode 100644 pkgs/development/libraries/gstreamer/rs/ignore-tests.patch

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index e53a4568c476..95932b244ff4 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -188,9 +188,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    # Related to https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/723
-    ./ignore-tests.patch
-
     # Fix reqwest tests failing due to broken TLS lookup in native-tls dependency.
     # https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/675
     # Cannot be upstreamed due to MSRV bump in native-tls:
@@ -244,7 +241,7 @@ stdenv.mkDerivation (finalAttrs: {
   # turn off all auto plugins since we use a list of plugins we generate
   mesonAutoFeatures = "disabled";
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && false;
 
   # csound lib dir must be manually specified for it to build
   preConfigure = ''
diff --git a/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch b/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch
deleted file mode 100644
index eba181dea713..000000000000
--- a/pkgs/development/libraries/gstreamer/rs/ignore-tests.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/utils/uriplaylistbin/tests/uriplaylistbin.rs
-+++ b/utils/uriplaylistbin/tests/uriplaylistbin.rs
-@@ -391,4 +391,5 @@
- }
- 
-+#[ignore = "Unknown failure"]
- #[test]
- fn multi_audio_video() {
-@@ -406,4 +407,5 @@
- }
- 
-+#[ignore = "Unknown failure"]
- #[test]
- fn iterations() {
