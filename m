From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: always use c++20
Date: Sun, 15 Mar 2026 14:18:53 +0000
Message-ID: <500088.patch.0dd8cb81a121@nixpkgs.nixlore.dev>
In-Reply-To: <500088@nixpkgs.nixlore.dev>
References: <500088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500088/commits/0dd8cb81a121b4304319f9f2a3ac63ac2cb23057
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index c27869edc59d..6dde5639d64a 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -10,7 +10,6 @@
   prometheus-cpp,
   nlohmann_json,
   nix-update-script,
-  cxxStandard ? null,
   enableHttp ? false,
   enableGrpc ? false,
   enablePrometheus ? false,
@@ -74,10 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_ELASTICSEARCH" enableElasticSearch)
     (lib.cmakeBool "WITH_ZIPKIN" enableZipkin)
     (lib.cmakeFeature "OTELCPP_PROTO_PATH" "${opentelemetry-proto}")
-  ]
-  ++ lib.optionals (cxxStandard != null) [
-    (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
-    (lib.cmakeFeature "WITH_STL" "CXX${cxxStandard}")
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "20")
+    (lib.cmakeFeature "WITH_STL" "CXX20")
   ];
 
   outputs = [
