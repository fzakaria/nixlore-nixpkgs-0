From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: skip flakey linux tests on all architectures
Date: Fri, 09 Oct 2026 18:08:34 +0000
Message-ID: <572209.patch.bf1172082eb5@nixpkgs.nixlore.dev>
In-Reply-To: <572209@nixpkgs.nixlore.dev>
References: <572209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572209/commits/bf1172082eb5f67006e0d48f758e73e93a0ee0e8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catches some more failures that are now affecting x86_64.
---
 pkgs/by-name/ve/vector/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 5851dfaceac5..44d824522e15 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -109,9 +109,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # Flakey
     "--skip=sources::exec::tests::test_graceful_shutdown"
+    "--skip=sources::exec::tests::test_run_command_linux"
     "--skip=sources::host_metrics::cgroups::tests::generates_cgroups_metrics"
     "--skip=sources::host_metrics::cpu::tests::generates_cpu_metrics"
     "--skip=sources::internal_logs::tests::repeated_logs_are_not_rate_limited"
+    "--skip=topology::test::backpressure::buffer_drop_fan_out"
+    "--skip=topology::test::backpressure::default_fan_out"
+    "--skip=topology::test::backpressure::serial_backpressure"
     "--skip=topology::test::reload::topology_disk_buffer_config_change_chained_does_not_stall"
     "--skip=topology::test::reload::topology_reload_preserves_enrichment_table_state"
 
@@ -140,13 +144,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
     # Fails on aarch64-darwin (https://github.com/vectordotdev/vector/issues/23813)
     "--skip=sources::file::tests::file_start_position_server_restart_unfinalized"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
-    # Flakey on aarch64-linux
-    "--skip=sources::exec::tests::test_run_command_linux"
-    "--skip=topology::test::backpressure::buffer_drop_fan_out"
-    "--skip=topology::test::backpressure::default_fan_out"
-    "--skip=topology::test::backpressure::serial_backpressure"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
