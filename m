From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] openmpCheckPhaseHook: init
Date: Wed, 08 Jul 2026 08:13:00 +0000
Message-ID: <539501.patch.fef053dbdaf6@nixpkgs.nixlore.dev>
In-Reply-To: <539501@nixpkgs.nixlore.dev>
References: <539501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539501/commits/fef053dbdaf6e07c4da07883895df7439fab36dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ff970916b975cfd1b79ff3751061526fe88614b)
---
 .../op/openmpCheckPhaseHook/omp-check-hook.sh        | 11 +++++++++++
 pkgs/by-name/op/openmpCheckPhaseHook/package.nix     | 12 ++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/op/openmpCheckPhaseHook/omp-check-hook.sh
 create mode 100644 pkgs/by-name/op/openmpCheckPhaseHook/package.nix

diff --git a/pkgs/by-name/op/openmpCheckPhaseHook/omp-check-hook.sh b/pkgs/by-name/op/openmpCheckPhaseHook/omp-check-hook.sh
new file mode 100644
index 000000000000..b3279b170360
--- /dev/null
+++ b/pkgs/by-name/op/openmpCheckPhaseHook/omp-check-hook.sh
@@ -0,0 +1,11 @@
+preCheckHooks+=('setupOmpCheck')
+preInstallCheckHooks+=('setupOmpCheck')
+
+
+setupOmpCheck() {
+  # Limit number of OpenMP threads. Default is "all cores".
+  # Using all cores causes high load on builders if checks are executed with NIX_BUILD_CORE parallelism.
+  # This gets even worse if multiple builds are scheduled on the same machine, potentially growing O(n^3) without explicit core limits.
+  export OMP_NUM_THREADS="${OMP_NUM_THREADS:-1}"
+}
+
diff --git a/pkgs/by-name/op/openmpCheckPhaseHook/package.nix b/pkgs/by-name/op/openmpCheckPhaseHook/package.nix
new file mode 100644
index 000000000000..9e30609e8de5
--- /dev/null
+++ b/pkgs/by-name/op/openmpCheckPhaseHook/package.nix
@@ -0,0 +1,12 @@
+{
+  lib,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "omp-checkPhase-hook";
+
+  __structuredAttrs = true;
+
+  meta.license = lib.licenses.mit;
+} ./omp-check-hook.sh
