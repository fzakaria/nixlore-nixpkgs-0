From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/51] vector: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:00 +0000
Message-ID: <488870.patch.4a19bb74d5e3@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/4a19bb74d5e323436f1836af4dbc915b6803ace1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index d3935e0f64a5..31f562a65bfc 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -63,25 +63,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zlib
   ];
 
-  # Fix build with gcc 15
-  # https://github.com/vectordotdev/vector/issues/22888
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  env = {
+    # Fix build with gcc 15
+    # https://github.com/vectordotdev/vector/issues/22888
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
 
-  # Without this, we get SIGSEGV failure
-  RUST_MIN_STACK = 33554432;
+    # Without this, we get SIGSEGV failure
+    RUST_MIN_STACK = 33554432;
 
-  # needed for internal protobuf c wrapper library
-  PROTOC = "${protobuf}/bin/protoc";
-  PROTOC_INCLUDE = "${protobuf}/include";
-  RUSTONIG_SYSTEM_LIBONIG = true;
+    # needed for internal protobuf c wrapper library
+    PROTOC = "${protobuf}/bin/protoc";
+    PROTOC_INCLUDE = "${protobuf}/include";
+    RUSTONIG_SYSTEM_LIBONIG = true;
 
-  TZDIR = "${tzdata}/share/zoneinfo";
+    TZDIR = "${tzdata}/share/zoneinfo";
 
-  # needed to dynamically link rdkafka
-  CARGO_FEATURE_DYNAMIC_LINKING = 1;
+    # needed to dynamically link rdkafka
+    CARGO_FEATURE_DYNAMIC_LINKING = 1;
 
-  CARGO_PROFILE_RELEASE_LTO = "fat";
-  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
+    CARGO_PROFILE_RELEASE_LTO = "fat";
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
+  };
 
   doCheck = true;
   checkType = "debug";
