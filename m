From: "dfdgsdfg" <dfdgsdfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.cargoSetupHook: limit Cargo jobs to NIX_BUILD_CORES
Date: Fri, 23 Oct 2026 02:29:54 +0000
Message-ID: <577631.patch.967015d0138e@nixpkgs.nixlore.dev>
In-Reply-To: <577631@nixpkgs.nixlore.dev>
References: <577631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577631/commits/967015d0138e6455c4812fff23e27b490d830b8d
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoBuildHook and cargoCheckHook pass `-j $NIX_BUILD_CORES`, but builds
that run Cargo through another build system (Meson, Make, CMake) fall
back to Cargo's default of one job per host CPU. Export CARGO_BUILD_JOBS
from cargoSetupHook so these builds respect the configured core count,
while keeping any value a package sets itself.

The export runs as a postUnpack hook because stdenv normalizes
NIX_BUILD_CORES (0 means all cores) only after sourcing setup hooks, and
Cargo rejects `jobs = 0`.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 862646b9d972..b4c9e13b526c 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -143,6 +143,16 @@ cargoUseSystemLibs() {
   export JEMALLOC_OVERRIDE="${JEMALLOC_OVERRIDE:-"$sentinel_dir/lib/libjemalloc"}"
 }
 
+# Cargo defaults to one job per host CPU. Limit builds that invoke Cargo
+# directly (e.g. through Meson or Make) to NIX_BUILD_CORES, like cargoBuildHook.
+# This runs in a phase because stdenv normalizes NIX_BUILD_CORES after
+# sourcing setup hooks.
+cargoSetupBuildJobs() {
+  export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-$NIX_BUILD_CORES}"
+}
+
+postUnpackHooks+=(cargoSetupBuildJobs)
+
 if [[ -z "${dontCargoUseSystemLibs-}" ]]; then
   preConfigureHooks+=(cargoUseSystemLibs)
 fi
