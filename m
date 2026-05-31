From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avm: init at 1.0.0
Date: Sun, 31 May 2026 23:43:41 +0000
Message-ID: <526548.patch.aaad7f797d95@nixpkgs.nixlore.dev>
In-Reply-To: <526548@nixpkgs.nixlore.dev>
References: <526548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526548/commits/aaad7f797d955d1f980b1c60ea3f391341000e2e
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tomas Rivera <tomas.riveral@icloud.com>
---
 pkgs/by-name/av/avm/package.nix | 61 +++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/av/avm/package.nix

diff --git a/pkgs/by-name/av/avm/package.nix b/pkgs/by-name/av/avm/package.nix
new file mode 100644
index 000000000000..f58f28fd1402
--- /dev/null
+++ b/pkgs/by-name/av/avm/package.nix
@@ -0,0 +1,61 @@
+{
+  cmake,
+  enableVmaf ? true,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  libvmaf,
+  perl,
+  pkg-config,
+  python3,
+  stdenv,
+  versionCheckHook,
+  yasm,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "avm";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "AOMediaCodec";
+    repo = "avm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dmMQfOP71DdjHZw6DpbiiOB5a9khIu6QnZ0F5WsMuM8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    perl
+    pkg-config
+    python3
+    yasm
+  ];
+
+  propagatedBuildInputs = lib.optional enableVmaf libvmaf;
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ]
+  ++ (lib.optional enableVmaf (lib.cmakeFeature "CONFIG_TUNE_VMAF" "1"));
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/AOMediaCodec/avm";
+    description = "AVM (AOM Video Model) is the reference software for AV2 codec from Alliance for Open Media";
+    changelog = "https://github.com/AOMediaCodec/avm/blob/${finalAttrs.src.tag}/CHANGELOG";
+    license = lib.licenses.bsd3Clear;
+    maintainers = with lib.maintainers; [ VlaDexa ];
+    mainProgram = "avmenc";
+  };
+})
