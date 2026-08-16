From: "Jono" <jono@foodnotblogs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: add baseline (x86-64-v2) variant for pre-Haswell CPUs
Date: Sun, 16 Aug 2026 17:45:11 +0000
Message-ID: <553390.patch.df4e2329eb7f@nixpkgs.nixlore.dev>
In-Reply-To: <553390@nixpkgs.nixlore.dev>
References: <553390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553390/commits/df4e2329eb7f1136df5821390cecb6f5f4d8e428
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.opencode builds from source via Bun, but Bun's Linux x86_64 build is
itself x86-64-v3 (Haswell+). The first call into V8 hits SHLX (BMI2) and
SIGILLs on older CPUs like Ivy Bridge (Xeon E3-1220 V2, 2012).

This adds passthru.baseline, which downloads the upstream prebuilt
opencode-linux-x64-baseline.tar.gz and patchelfs it. No Bun involvement at
build or run time, so it works on hosts that can't run the v3 native build
or even execute Bun itself.

Accessible via pkgs.opencode.passthru.baseline. The default (pkgs.opencode)
is unchanged for Haswell+ hosts.

Ref: https://github.com/anomalyco/opencode/issues/24876
Ref: https://github.com/oven-sh/bun/issues/30613
Ref: https://github.com/NixOS/nixpkgs/pull/547108
---
 pkgs/by-name/op/opencode/baseline.nix | 70 +++++++++++++++++++++++++++
 pkgs/by-name/op/opencode/package.nix  |  5 ++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/op/opencode/baseline.nix

diff --git a/pkgs/by-name/op/opencode/baseline.nix b/pkgs/by-name/op/opencode/baseline.nix
new file mode 100644
index 000000000000..96716221f358
--- /dev/null
+++ b/pkgs/by-name/op/opencode/baseline.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  patchelf,
+  makeBinaryWrapper,
+  ripgrep,
+  glibc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencode";
+  version = "1.18.18";
+
+  src = fetchurl {
+    url = "https://github.com/anomalyco/opencode/releases/download/v${finalAttrs.version}/opencode-linux-x64-baseline.tar.gz";
+    hash = "sha256-BZFGVYVMHatI8NUqivj3SWfk4m2vh9/mU09X55moU9c=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  # The upstream tarball has a single `opencode` file at the archive root
+  # (no subdir). With sourceRoot left as the default, the unpacker rejects
+  # tarballs that don't produce any directories under it.
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    patchelf
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # The upstream tarball extracts to a single `opencode` file at the root
+    # (no subdir). Install to $out/libexec/opencode so the wrapper below can
+    # safely create $out/bin/opencode without colliding.
+    install -Dm755 opencode $out/libexec/opencode
+
+    # patchelf --no-sort avoids autoPatchelf's program-header expansion, which
+    # corrupts Bun-compiled binaries (observed by the libexec binary
+    # reporting Bun's version instead of opencode's own after autoPatchelf).
+    patchelf --no-sort --set-interpreter "${lib.getLib glibc}/lib/ld-linux-x86-64.so.2" $out/libexec/opencode
+
+    # Shell wrapper so makeBinaryWrapper's ELF-vs-script heuristics don't
+    # fight us; also keeps ripgrep on PATH (opencode shells out to `rg`).
+    makeWrapper $out/libexec/opencode $out/bin/opencode \
+      --prefix PATH : ${lib.makeBinPath [ ripgrep ]}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = [
+    "nix-update"
+    "--flake"
+    "opencode"
+  ];
+
+  meta = {
+    description = "AI coding agent built for the terminal (pre-Haswell baseline x86_64 build)";
+    homepage = "https://github.com/anomalyco/opencode";
+    changelog = "https://github.com/anomalyco/opencode/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "opencode";
+  };
+})
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index cf2499df56b4..f98e966706f9 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   bun,
+  callPackage,
   darwin,
   fetchFromGitHub,
   makeBinaryWrapper,
@@ -206,6 +207,10 @@ stdenv.mkDerivation (finalAttrs: {
       tui = "${finalAttrs.finalPackage}/share/tui.json";
     };
     node_modules = node_modules finalAttrs;
+    # Pre-built upstream `opencode-linux-x64-baseline.tar.gz` for hosts that
+    # can't run the v3 native build (e.g. Ivy Bridge, no BMI2/AVX2). Boots
+    # from V8's `SHLX` trap; see ./baseline.nix for details.
+    baseline = callPackage ./baseline.nix { };
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
