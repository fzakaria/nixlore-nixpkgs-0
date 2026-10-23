From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: fix cross compilation
Date: Fri, 23 Oct 2026 16:03:29 +0000
Message-ID: <577928.patch.52d49d865c46@nixpkgs.nixlore.dev>
In-Reply-To: <577928@nixpkgs.nixlore.dev>
References: <577928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577928/commits/52d49d865c46ce6635c09766e483bddf1106e46c
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 42ac67f62ac8..77fae2636c67 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -49,7 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin ./0002-Disable-segfaulting-test-on-Darwin.patch;
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals (enableGrpc && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ grpc ];
 
   buildInputs = [
     curl
@@ -79,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "OTELCPP_WITH_BENCHMARK" false)
+    (lib.cmakeBool "WITH_EXAMPLES" (!enableGrpc))
     (lib.cmakeBool "OTELCPP_WITH_OTLP_HTTP" enableHttp)
     (lib.cmakeBool "OTELCPP_WITH_OTLP_GRPC" enableGrpc)
     (lib.cmakeBool "OTELCPP_WITH_PROMETHEUS" enablePrometheus)
@@ -123,6 +127,21 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -134,7 +153,5 @@ stdenv.mkDerivation (finalAttrs: {
       panicgh
     ];
     platforms = lib.platforms.all;
-    # https://github.com/protocolbuffers/protobuf/issues/14492
-    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   };
 })
