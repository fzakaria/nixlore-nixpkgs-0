From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-tuwunel: 1.9.4 -> 2.0.0-assets
Date: Thu, 12 Nov 2026 20:11:15 +0000
Message-ID: <587355.patch.0696230bee57@nixpkgs.nixlore.dev>
In-Reply-To: <587355@nixpkgs.nixlore.dev>
References: <587355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587355/commits/0696230bee5716dd4db29137bffc903d58b44ebd
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-tuwunel/package.nix | 26 +++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index 9b0c659421ed..1516f3216493 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -91,13 +91,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-tuwunel";
-  version = "1.9.4";
+  version = "2.0.0-assets";
 
   src = fetchFromGitHub {
     owner = "matrix-construct";
     repo = "tuwunel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TuX1JOCTOaynGho9lGpBKjuoJQXT69kp25FM99rDGcg=";
+    hash = "sha256-klBp0a9ad+TTNr5t3CDhCpM/t5Ndqw3FIxVvm6kMmvA=";
   };
 
   # Integration tests require networking. Only run the unit tests.
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bins"
   ];
 
-  cargoHash = "sha256-bQxdrPghImV6OytnTGtoVyEEh80FfI4ApYNE0zsoETI=";
+  cargoHash = "sha256-f7864AwkfSnYLYuFjHLXGKmf+vZoSp4cm+ROIzXBeBw=";
 
   nativeBuildInputs = [
     pkg-config
@@ -134,17 +134,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   buildNoDefaultFeatures = true;
-  # See https://github.com/matrix-construct/tuwunel/blob/main/src/main/Cargo.toml
-  # for available features.
+  # See [1] for the default features and [2]  for an explanation as to what they do.
+  #
+  # [1]: https://github.com/matrix-construct/tuwunel/blob/main/src/main/Cargo.toml
+  # [2]: https://matrix-construct.github.io/tuwunel/development/build-features.html#cargo-features
+  #
   # We enable all default features except jemalloc and io_uring, which
   # we guard behind our own (default-enabled) flags.
   buildFeatures = [
     "brotli_compression"
+    "bzip2_compression"
+    "console"
+    "cpu_affinity"
     "direct_tls"
     "element_hacks"
+    "email"
+    "gcs_storage"
     "gzip_compression"
+    "jwt_login"
+    "lz4_compression"
+    "markdown"
+    "mas"
     "media_thumbnail"
+    "oidc"
     "release_max_log_level"
+    "s3_storage"
+    "sentry_telemetry"
+    "synapse_admin"
     "systemd"
     "url_preview"
     "zstd_compression"
