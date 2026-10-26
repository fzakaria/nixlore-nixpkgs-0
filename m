From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: fix cross compilation
Date: Mon, 26 Oct 2026 16:16:30 +0000
Message-ID: <579292.patch.ef43f882c809@nixpkgs.nixlore.dev>
In-Reply-To: <579292@nixpkgs.nixlore.dev>
References: <579292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579292/commits/ef43f882c8099c8ab3cb2b764ea5fdcd0d3d7199
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52d49d865c46ce6635c09766e483bddf1106e46c)
---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index e144e405b3a0..08122ce06631 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin ./0002-Disable-segfaulting-test-on-Darwin.patch;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals (enableGrpc && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ grpc ];
 
   buildInputs = [
     curl
@@ -70,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "WITH_BENCHMARK" false)
+    (lib.cmakeBool "WITH_EXAMPLES" (!enableGrpc))
     (lib.cmakeBool "WITH_OTLP_HTTP" enableHttp)
     (lib.cmakeBool "WITH_OTLP_GRPC" enableGrpc)
     (lib.cmakeBool "WITH_PROMETHEUS" enablePrometheus)
@@ -111,6 +115,21 @@ stdenv.mkDerivation (finalAttrs: {
       enableElasticSearch = true;
       enableZipkin = true;
     };
+    http = opentelemetry-cpp.override {
+      enableHttp = true;
+    };
+    grpc = opentelemetry-cpp.override {
+      enableGrpc = true;
+    };
+    prometheus = opentelemetry-cpp.override {
+      enablePrometheus = true;
+    };
+    elasticSearch = opentelemetry-cpp.override {
+      enableElasticSearch = true;
+    };
+    zipkin = opentelemetry-cpp.override {
+      enableZipkin = true;
+    };
   };
 
   meta = {
@@ -122,7 +141,5 @@ stdenv.mkDerivation (finalAttrs: {
       panicgh
     ];
     platforms = lib.platforms.all;
-    # https://github.com/protocolbuffers/protobuf/issues/14492
-    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   };
 })
