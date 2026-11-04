From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb: discard unit test output on all platforms
Date: Wed, 04 Nov 2026 21:21:17 +0000
Message-ID: <583325.patch.e9e4e53ad9a1@nixpkgs.nixlore.dev>
In-Reply-To: <583325@nixpkgs.nixlore.dev>
References: <583325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583325/commits/e9e4e53ad9a19ad46ed9fb0dd3100c2a02e39f93
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install check sends the stdout of DuckDB's unit test runner to
/dev/null, but only on x86_64 (4f1b1fac3d3d16854a998e3f2171f2f42e18dbae,
https://hydra.nixos.org/build/337747651). On aarch64-linux the output
still goes to the build log and exceeds Hydra's default log size limit
(64 MiB): on the nixos-cuda Hydra the duckdb-1.5.5 build in
https://hydra.nixos-cuda.org/build/1285288 hit it, and 469 aarch64 jobs
in https://hydra.nixos-cuda.org/eval/52113 were aborted with "Log limit
exceeded" as a result.

Locally on aarch64-linux, the unpatched install check wrote ~184 MiB,
99.8% of it spaces: the runner's stdout is the builder's pseudo-terminal,
so DuckDB's Catch prints test progress in its TTY mode and pads every
line to the terminal width, which it reads with ioctl(TIOCGWINSZ) on
stdin. Stdin is /dev/null in the sandbox, so the call fails and the
width is uninitialized garbage (~44k columns here).

Discard the output on every platform. Failures stay visible: the
sqllogictest failure details and the final failure summary are written
to stderr, and the runner's exit status is non-zero when a test fails.

The x86_64 drvPath is unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/du/duckdb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 6958e97117f3..fd77f6f26a4c 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -171,12 +171,14 @@ stdenv.mkDerivation (finalAttrs: {
       );
       LD_LIBRARY_PATH = lib.optionalString stdenv.hostPlatform.isDarwin "DY" + "LD_LIBRARY_PATH";
     in
-    # FIXME: do something about the excessive logging on x86_64-linux (> 250 MiB).
+    # FIXME: the unit tests' stdout is huge (> 250 MiB on x86_64-linux,
+    # ~184 MiB on aarch64-linux), mostly progress lines padded to a garbage terminal
+    # width, far beyond Hydra's default log size limit (64 MiB); discard it everywhere.
     ''
       runHook preInstallCheck
       (($(ulimit -n) < 1024)) && ulimit -n 1024
 
-      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes}${lib.optionalString stdenv.hostPlatform.isx86_64 " >/dev/null"}
+      HOME="$(mktemp -d)" ${LD_LIBRARY_PATH}="$lib/lib" ./test/unittest ${toString excludes} >/dev/null
 
       runHook postInstallCheck
     '';
