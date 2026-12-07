From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arti: 2.8.0 -> 2.9.0
Date: Mon, 07 Dec 2026 12:22:43 +0000
Message-ID: <598739.patch.8b4aa2f989a1@nixpkgs.nixlore.dev>
In-Reply-To: <598739@nixpkgs.nixlore.dev>
References: <598739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598739/commits/8b4aa2f989a110da695d3dbd971414c5c1e4f50b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.torproject.org/arti_2_9_0_released/
changelog: https://gitlab.torproject.org/tpo/core/arti/-/blob/arti-v2.9.0/CHANGELOG.md
diff: https://gitlab.torproject.org/tpo/core/arti/-/compare/arti-v2.8.0...arti-v2.9.0
(cherry picked from commit a4aeb3c873667ee07c6690766081d54e45087e02)
---
 pkgs/by-name/ar/arti/package.nix | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ar/arti/package.nix b/pkgs/by-name/ar/arti/package.nix
index 2f658aeefb77..04aac1059429 100644
--- a/pkgs/by-name/ar/arti/package.nix
+++ b/pkgs/by-name/ar/arti/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arti";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
@@ -22,23 +22,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "core";
     repo = "arti";
     tag = "arti-v${finalAttrs.version}";
-    hash = "sha256-InCAlqPG2p5q049aiPgMZu32LWZQbaqd06amnxrKcEo=";
+    hash = "sha256-mU4GdpMu1qNf29Ntbii0rXDmOSXtETOji7GPvlKAu0Q=";
   };
 
   # Working around a bug in cargo that appears with cargo-auditable, see
   # https://github.com/rust-secure-code/cargo-auditable/issues/124.
   postPatch = ''
-    substituteInPlace crates/arti/Cargo.toml \
-      --replace-fail '"http"' '"dep:http"' \
-      --replace-fail '"tokio-util"' '"dep:tokio-util"' \
-      --replace-fail '"opentelemetry-appender-tracing",' ""
-
+    substituteInPlace crates/arti-relay/Cargo.toml \
+      --replace-fail '"dep:opentelemetry-appender-tracing"' '"opentelemetry-appender-tracing"'
     substituteInPlace crates/equix/Cargo.toml \
       --replace-fail '"dep:visibility"' '"visibility"'
+    substituteInPlace crates/tor-async-utils/Cargo.toml \
+      --replace-fail '"dep:tokio-util"' '"tokio-util"'
+    substituteInPlace crates/tor-bin-common/Cargo.toml \
+      --replace-fail '"dep:secmem-proc"' '"secmem-proc"'
+    substituteInPlace crates/tor-dircommon/Cargo.toml \
+      --replace-fail '"dep:http"' '"http"'
+    substituteInPlace crates/tor-geoip/Cargo.toml \
+      --replace-fail '"dep:derive-deftly"' '"derive-deftly"'
   '';
 
   buildAndTestSubdir = "crates/arti";
-  cargoHash = "sha256-grgIqU1gw1UqeGgR4aR7cAOxBW91F12bHMgOj4pgLcY=";
+  cargoHash = "sha256-hlB0N4mU5xeIcYjAuScgXMlQ283sr7nLUvmgWBM8Ji0=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -52,18 +57,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # downsides are increased binary size and memory usage for building, but
   # those are acceptable for nixpkgs
   buildFeatures = [ "full" ];
-
-  # several tests under `full` require access to internal types, which are
-  # currently marked as experimental for public usage.
   checkFeatures = [
     "full"
     "experimental-api"
   ];
 
-  checkFlags = [
-    # problematic test that hangs the build
-    "--skip=reload_cfg::test::watch_single_file"
-  ];
+  # problematic test that hangs the build
+  checkFlags = [ "--skip=reload_cfg::test::watch_single_file" ];
 
   # some of the CLI tests attempt to validate that the filesystem and runtime
   # environment are securely configured, which breaks inside the nix build
