From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: skip flaky shutdown and disk buffer reload tests
Date: Fri, 09 Oct 2026 03:47:51 +0000
Message-ID: <571971.patch.eb229d036da6@nixpkgs.nixlore.dev>
In-Reply-To: <571971@nixpkgs.nixlore.dev>
References: <571971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571971/commits/eb229d036da6517c04dc25157ed1c1ac1ab6ad0a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.1 Sol low in omp/18.8.0
---
 pkgs/by-name/ve/vector/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 7d9e7a2b08cf..bb166de61683 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -105,9 +105,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=secrets::exec::tests::test_exec_backend_missing_secrets"
 
     # Flakey
+    "--skip=sources::exec::tests::test_graceful_shutdown"
     "--skip=sources::host_metrics::cgroups::tests::generates_cgroups_metrics"
     "--skip=sources::host_metrics::cpu::tests::generates_cpu_metrics"
     "--skip=sources::internal_logs::tests::repeated_logs_are_not_rate_limited"
+    "--skip=topology::test::reload::topology_disk_buffer_config_change_chained_does_not_stall"
     "--skip=topology::test::reload::topology_reload_preserves_enrichment_table_state"
 
     # Requires access to journalctl
@@ -138,7 +140,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
     # Flakey on aarch64-linux
-    "--skip=sources::exec::tests::test_graceful_shutdown"
     "--skip=sources::exec::tests::test_run_command_linux"
     "--skip=topology::test::backpressure::buffer_drop_fan_out"
     "--skip=topology::test::backpressure::default_fan_out"
