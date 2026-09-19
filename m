From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: add tests.cuda.gpuCheck for GPU-test discovery
Date: Sat, 19 Sep 2026 14:04:42 +0000
Message-ID: <564935.patch.1f1737262823@nixpkgs.nixlore.dev>
In-Reply-To: <564935@nixpkgs.nixlore.dev>
References: <564935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564935/commits/1f17372628238ffdc7ff73c322641c6ed2538fe7
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPU-test discovery conventions match the gpuCheck name: the NixOS-CUDA
Hydra gpu-checks jobset builds every passthru tests.<name>.gpuCheck and
ignores everything else, and writeGpuTestPython likewise exposes its
tests as passthru.gpuCheck. XLA's GPU-host suites (pjrt, nccl, hlo)
follow the documented cudaSupport convention -- placed under
tests.cuda with requiredSystemFeatures = [ "cuda" ] -- but are not
named gpuCheck, so no auto-discovering CI ever executes them.

Add tests.cuda.gpuCheck, a single derivation running all three GPU-host
suites with logs collected under its output directory, and expose the
composite script as testers.cuda.gpu for direct runs. The individual
tests remain available for targeted runs and finer failure isolation,
so a gpuCheck failure still narrows quickly via the per-suite entries.

Add an eval.nix assertion for the new requiredSystemFeatures contract
and document the naming convention in the package-local tests README.
Note that the CUDA-enabled package itself is not yet on the stable
channels, so nothing downstream changes until it propagates.

Verification: nix-instantiate --eval --strict of tests/eval.nix passes
including the new assertion; the generated composite script passes
shellcheck (as it must at build time via writeShellApplication).
---
 pkgs/by-name/xl/xla/tests/README.md   |  6 ++++++
 pkgs/by-name/xl/xla/tests/default.nix | 20 ++++++++++++++++++++
 pkgs/by-name/xl/xla/tests/eval.nix    |  1 +
 3 files changed, 27 insertions(+)

diff --git a/pkgs/by-name/xl/xla/tests/README.md b/pkgs/by-name/xl/xla/tests/README.md
index fc6c6381d051..dd0c68a294ec 100644
--- a/pkgs/by-name/xl/xla/tests/README.md
+++ b/pkgs/by-name/xl/xla/tests/README.md
@@ -79,6 +79,12 @@ nix-build --no-out-link --expr '
 '
 ```
 
+`tests.cuda.gpuCheck` runs all three GPU-host suites in a single derivation with
+logs under its output directory. GPU-test discovery conventions match the
+`gpuCheck` name (e.g. the NixOS-CUDA Hydra gpu-checks jobset builds every
+`tests.<name>.gpuCheck`), so use that attribute when adding the suites to an
+auto-discovering CI.
+
 For an interactive run of the same PJRT suite, select its tester:
 
 ```sh
diff --git a/pkgs/by-name/xl/xla/tests/default.nix b/pkgs/by-name/xl/xla/tests/default.nix
index cf7fe4751c41..479d0b8fad19 100644
--- a/pkgs/by-name/xl/xla/tests/default.nix
+++ b/pkgs/by-name/xl/xla/tests/default.nix
@@ -116,6 +116,19 @@ let
     '';
   };
 
+  # Runs every GPU-host suite with logs collected under the argument directory.
+  # Not used when !cudaSupport: pjrtTester "cuda" references the GPU plugin.
+  gpuCheckTester = pkgs.writeShellApplication {
+    name = "xla-gpu";
+    runtimeInputs = [ pkgs.coreutils ];
+    text = ''
+      logs=''${1:-$(mktemp -d -t xla-gpu.XXXXXXXX)}
+      ${lib.getExe (pjrtTester "cuda")} "$logs/pjrt"
+      ${lib.getExe ncclTester} "$logs/nccl"
+      ${lib.getExe hloTester} "$logs/hlo"
+    '';
+  };
+
   runtimeClosure = pkgs.closureInfo { rootPaths = [ xla ]; };
   installConfig = pkgs.writeText "xla-install-check.json" (
     builtins.toJSON {
@@ -196,6 +209,7 @@ in
       nccl = ncclTester;
       hlo = hloTester;
       install = installTester;
+      gpu = gpuCheckTester;
     };
   };
 
@@ -212,6 +226,12 @@ in
       pjrt = check "pjrt-cuda" (pjrtTester "cuda") [ "cuda" ];
       nccl = check "nccl-cuda" ncclTester [ "cuda" ];
       hlo = check "hlo-cuda" hloTester [ "cuda" ];
+      # Conventional gpuCheck name for GPU-test discovery, which matches
+      # tests.<name>.gpuCheck attrs with requiredSystemFeatures and ignores
+      # everything else (e.g. the NixOS-CUDA Hydra gpu-checks jobset). Runs all
+      # GPU-host suites in one derivation; pjrt, nccl, and hlo remain available
+      # separately for targeted runs and finer failure isolation.
+      gpuCheck = check "gpu-check" gpuCheckTester [ "cuda" ];
       install = check "install-cuda" installTester [ ];
       configure = pkgs.callPackage ./cuda-configure.nix { inherit xla cudaPackages; };
       configureOverride =
diff --git a/pkgs/by-name/xl/xla/tests/eval.nix b/pkgs/by-name/xl/xla/tests/eval.nix
index d860cf0f3a0c..45d1c7b860c6 100644
--- a/pkgs/by-name/xl/xla/tests/eval.nix
+++ b/pkgs/by-name/xl/xla/tests/eval.nix
@@ -81,6 +81,7 @@ assert cpu.tests.cuda == { } && cpu.testers.cuda == { };
 assert gpu.tests.cuda.pjrt.requiredSystemFeatures == [ "cuda" ];
 assert gpu.tests.cuda.hlo.requiredSystemFeatures == [ "cuda" ];
 assert gpu.tests.cuda.nccl.requiredSystemFeatures == [ "cuda" ];
+assert gpu.tests.cuda.gpuCheck.requiredSystemFeatures == [ "cuda" ];
 assert gpu.tests.cuda.install.requiredSystemFeatures == [ ];
 assert gpu.tests.cuda.configure.requiredSystemFeatures == [ "big-parallel" ];
 assert gpu.tests.cuda.configureOverride.requiredSystemFeatures == [ "big-parallel" ];
