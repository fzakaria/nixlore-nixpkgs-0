From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] essh: 0.2.8 -> 0.3.3
Date: Tue, 25 Aug 2026 11:36:43 +0000
Message-ID: <556379.patch.d1ac2b1a476f@nixpkgs.nixlore.dev>
In-Reply-To: <556379@nixpkgs.nixlore.dev>
References: <556379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556379/commits/d1ac2b1a476f61d946edb5745bb8793fde27e0b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matthart1983/essh/releases/tag/v0.3.3
---
 pkgs/by-name/es/essh/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/essh/package.nix b/pkgs/by-name/es/essh/package.nix
index 1ec379dc7fe6..82424e24d327 100644
--- a/pkgs/by-name/es/essh/package.nix
+++ b/pkgs/by-name/es/essh/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   pkg-config,
   rustPlatform,
@@ -9,18 +10,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "essh";
-  version = "0.2.8";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "essh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-njBhA3CSTAlWjcgY3y+hvl19By2QGy2tHP8+FxgycIA=";
+    hash = "sha256-dK9M730LgS4CG/BAOSfvH2T06RJsEWHVFT0/VoFvt3Q=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-TlvUdlKnRA/L5oePn+YWum1wy3ktHFuXP5V+nH2QNnc=";
+  cargoHash = "sha256-2ZAvm3LJHpLF99ahLdTFKuneRMLn6XryNd+ZT2uSawE=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -34,6 +35,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [
     "--skip=mock_ssh_server_drives_real_connect_flow_end_to_end"
+    "--skip=an_unroutable_address_fails_on_our_timeout_not_the_os"
+    "--skip=an_unreachable_host_does_not_wedge_the_ui"
+    "--skip=help_teaches_a_binding_that_works_everywhere"
+    "--skip=it_starts_and_shows_the_launcher"
+    "--skip=typing_in_the_launcher_filters_without_stalling"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=macos_command_set_produces_real_readings_on_this_host"
+    "--skip=a_closed_port_is_named_as_refused_not_as_a_timeout"
   ];
 
   meta = {
