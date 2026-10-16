From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 1.2.1 -> 1.2.2
Date: Fri, 16 Oct 2026 06:44:30 +0000
Message-ID: <574730.patch.7fd6503fd602@nixpkgs.nixlore.dev>
In-Reply-To: <574730@nixpkgs.nixlore.dev>
References: <574730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574730/commits/7fd6503fd602ec88043217a804358b20436dd624
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kunobi-ninja/kache/releases/tag/v1.2.2

The upstream test suites in earlier versions failed on Hydra despite
passing locally, with recurring failures involving reclaimable space and
disk-pressure recovery. The exact set of failing tests varied between
builds. Compiling and running the suite also accounted for roughly half
of total build time, mostly spent compiling the test binary.

Disable the suite and remove its test-only inputs and settings to
unblock Hydra builds and reduce build time. Keep the installed-binary
version check enabled.

Assisted-by: codex cli, GPT 6 Astra medium
---
 pkgs/by-name/ka/kache/package.nix | 36 ++++++++-----------------------
 1 file changed, 9 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 62bea41a1fc7..11e43a39918c 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -1,5 +1,4 @@
 {
-  cacert,
   fetchFromGitHub,
   lib,
   nix-update-script,
@@ -9,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "1.2.1";
+  version = "1.2.2";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -18,43 +17,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j3ZfQQcWZdPy7FTObe10a8DNaC1nVy1DG5TnErGEK00=";
+    hash = "sha256-thzKe50UE6CKYYfKNrVyNdgQdAqr0bLRYOZzvWwlxW8=";
   };
 
-  cargoHash = "sha256-aGDfVia8sF4tvOh2gedcSar/0o9vOV6cNN531TdTQjk=";
+  cargoHash = "sha256-wgBi4CqPgab15O6y0n0re2aZ5QV02LbIlktQVlD8rVQ=";
 
-  nativeCheckInputs = [ cacert ];
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   cargoBuildFlags = [
     "-p"
     "kache"
   ];
-  cargoTestFlags = [
-    "-p"
-    "kache"
-    "--bins" # exclude integration tests
-  ];
-
-  checkFlags =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      # This test assumes reads update access times, which fails on noatime filesystems.
-      "--skip=unit_prune::tests::probes_whether_reads_move_an_armed_access_time"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # The tmutil xattr test shells out to /usr/bin/tmutil which isn't in the sandbox.
-      "--skip=store::tests::test_exclude_from_indexing_sets_tmutil_xattr"
-      # Nix's sandbox rejects sandbox_apply for these nested sandbox fixtures.
-      # The regular macOS CI job runs both against real allowed/denied processes.
-      "--skip=fallback::macos::tests::policy_distinguishes_denied_and_allowed_output"
-      "--skip=sandbox_preflight_bypasses_denied_server_but_keeps_allowed_server"
-    ];
 
+  # The upstream suite is expensive to compile and has filesystem-sensitive failures on Hydra:
+  # - cli::tests::target_rows_report_each_worktree_and_sort_by_what_frees_most
+  #   reports equal reclaimable sizes for different-sized fixtures on ZFS.
+  # - target_cleanup::tests::pressure_recovery_waits_for_a_build_lock_then_removes_an_idle_target
+  #   assumes a 64 KiB fixture has at least 64 KiB of reclaimable space.
+  doCheck = false;
   doInstallCheck = true;
 
-  # planner_client / remote_backend tests bind 127.0.0.1
-  __darwinAllowLocalNetworking = true;
-
   postInstall = lib.optionalString stdenv.hostPlatform.isUnix ''
     mkdir -p "$shims/bin"
     for name in cc c++ gcc g++ clang clang++; do
