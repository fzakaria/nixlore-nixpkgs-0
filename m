From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ttsim: init at 1.16.0
Date: Sat, 07 Nov 2026 06:00:25 +0000
Message-ID: <584294.patch.7cced33472c6@nixpkgs.nixlore.dev>
In-Reply-To: <584294@nixpkgs.nixlore.dev>
References: <584294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584294/commits/7cced33472c6b029f8aa900b290bdda73d673f91
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tenstorrent/ttsim

Full-system simulator of Tenstorrent Wormhole and Blackhole accelerators,
built from source. tt-metal drives it through TT_METAL_SIMULATOR, so
Tenstorrent software can be developed and tested without hardware.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/tt/ttsim/package.nix   | 72 +++++++++++++++++++++++++++++
 pkgs/by-name/tt/ttsim/test-pci-id.c | 30 ++++++++++++
 pkgs/by-name/tt/ttsim/tests.nix     | 13 ++++++
 3 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttsim/package.nix
 create mode 100644 pkgs/by-name/tt/ttsim/test-pci-id.c
 create mode 100644 pkgs/by-name/tt/ttsim/tests.nix

diff --git a/pkgs/by-name/tt/ttsim/package.nix b/pkgs/by-name/tt/ttsim/package.nix
new file mode 100644
index 000000000000..281abf46ee01
--- /dev/null
+++ b/pkgs/by-name/tt/ttsim/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  callPackage,
+}:
+
+let
+  # Simulator configurations from src/rules.py; bh_x32 needs -mcmodel=medium, which is x86_64 only
+  configs = [
+    "wh"
+    "wh_x2"
+    "wh_x8"
+    "wh_x32"
+    "bh"
+    "bh_x2"
+    "bh_x4"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isx86_64 "bh_x32";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ttsim";
+  version = "1.16.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "ttsim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L6FcCtnazmDFvE72hCtABz9I6it9BIvAKhBMfBaqza4=";
+  };
+
+  nativeBuildInputs = [ python3 ];
+
+  # make.py runs each step with a minimal environment unless --inherit-env is given, which would
+  # hide the cc wrapper's variables. Only release configurations are built; debug ones are for
+  # simulator development, and the standalone riscv64 system simulator needs a guest image to be
+  # useful, so it is left out. Upstream compiles x86_64 with -march=x86-64-v3, so x86_64 builds
+  # need an AVX2 CPU (Haswell or newer).
+  buildPhase = ''
+    runHook preBuild
+    python3 make.py --inherit-env -j $NIX_BUILD_CORES \
+      ${lib.concatMapStringsSep " " (c: "src/_out/release_${c}/libttsim.so") configs}
+    runHook postBuild
+  '';
+
+  # Libraries keep the upstream release asset names (libttsim_bh.so); tt-metal loads one through
+  # TT_METAL_SIMULATOR
+  installPhase = ''
+    runHook preInstall
+    ${lib.concatMapStringsSep "\n" (
+      c: "install -Dm755 src/_out/release_${c}/libttsim.so $out/lib/libttsim_${c}.so"
+    ) configs}
+    runHook postInstall
+  '';
+
+  passthru.tests.pci-id = callPackage ./tests.nix { ttsim = finalAttrs.finalPackage; };
+
+  meta = {
+    description = "Full-system simulator of Tenstorrent Wormhole and Blackhole accelerators";
+    homepage = "https://github.com/tenstorrent/ttsim";
+    changelog = "https://github.com/tenstorrent/ttsim/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hz2 ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/tt/ttsim/test-pci-id.c b/pkgs/by-name/tt/ttsim/test-pci-id.c
new file mode 100644
index 000000000000..4f493fa60289
--- /dev/null
+++ b/pkgs/by-name/tt/ttsim/test-pci-id.c
@@ -0,0 +1,30 @@
+// Load a simulator, start it, and read the first endpoint's vendor and device ID
+#include <dlfcn.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+
+int main(int argc, char **argv) {
+  if (argc != 3) {
+    fprintf(stderr, "usage: %s LIBTTSIM EXPECTED_ID\n", argv[0]);
+    return 2;
+  }
+  void *lib = dlopen(argv[1], RTLD_NOW);
+  if (!lib) {
+    fprintf(stderr, "%s\n", dlerror());
+    return 1;
+  }
+  void (*init)(void) = (void (*)(void))dlsym(lib, "libttsim_init");
+  void (*fini)(void) = (void (*)(void))dlsym(lib, "libttsim_exit");
+  uint32_t (*rd)(uint32_t, uint32_t) = (uint32_t (*)(uint32_t, uint32_t))dlsym(lib, "libttsim_pci_config_rd32");
+  if (!init || !fini || !rd) {
+    fprintf(stderr, "missing libttsim entry point\n");
+    return 1;
+  }
+  init();
+  uint32_t id = rd(0, 0);
+  fini();
+  uint32_t want = (uint32_t)strtoul(argv[2], NULL, 16);
+  printf("pci id 0x%08x\n", id);
+  return id == want ? 0 : 1;
+}
diff --git a/pkgs/by-name/tt/ttsim/tests.nix b/pkgs/by-name/tt/ttsim/tests.nix
new file mode 100644
index 000000000000..7e1656ca948f
--- /dev/null
+++ b/pkgs/by-name/tt/ttsim/tests.nix
@@ -0,0 +1,13 @@
+{
+  runCommandCC,
+  ttsim,
+}:
+
+# Start each simulated chip and check the PCI ID it reports: vendor 0x1e52 (Tenstorrent), device
+# 0x401e (Wormhole) or 0xb140 (Blackhole), as set in upstream src/pcie.cpp
+runCommandCC "ttsim-pci-id" { meta.timeout = 300; } ''
+  $CC -std=c11 -Wall -Werror -o test ${./test-pci-id.c} -ldl
+  ./test ${ttsim}/lib/libttsim_wh.so 401e1e52
+  ./test ${ttsim}/lib/libttsim_bh.so b1401e52
+  touch $out
+''
