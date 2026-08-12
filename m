From: =?utf-8?q?Eren_Ar=C4=B1?= <erenari27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aegisbpf: init at 0.9.0-unstable-2026-08-12
Date: Wed, 12 Aug 2026 09:51:24 +0000
Message-ID: <551808.patch.72533fe80355@nixpkgs.nixlore.dev>
In-Reply-To: <551808@nixpkgs.nixlore.dev>
References: <551808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808/commits/72533fe80355a9afba068d5d9874af5f18f948cb
X-GitHub-Login: ErenAri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BPF-LSM runtime-security agent (https://github.com/ErenAri/Aegis-BPF).
x86_64-linux; builds hermetically via a checked-in vmlinux.h and unwrapped
LLVM-18 clang for the BPF object.

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/by-name/ae/aegisbpf/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ae/aegisbpf/package.nix

diff --git a/pkgs/by-name/ae/aegisbpf/package.nix b/pkgs/by-name/ae/aegisbpf/package.nix
new file mode 100644
index 000000000000..3b01eedce3b7
--- /dev/null
+++ b/pkgs/by-name/ae/aegisbpf/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  bpftools,
+  libbpf,
+  elfutils,
+  zlib,
+  zstd,
+  linuxHeaders,
+  llvmPackages_18,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aegisbpf";
+  version = "0.9.0-unstable-2026-08-12";
+
+  src = fetchFromGitHub {
+    owner = "ErenAri";
+    repo = "Aegis-BPF";
+    rev = "d0fa0012faef63a885bd6316630d5896bd56a4b4";
+    hash = "sha256-DwhxjcDM6eZ2Dzi6uGigLUSEfKYjRehLfrW5jVqZiMs=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    # Unwrapped LLVM-18 clang builds the BPF object with exactly `-target bpf`:
+    # the stdenv cc-wrapper injects hardening flags (e.g. -fzero-call-used-regs)
+    # the bpf target rejects, and newer LLVM regresses BPF stack usage past the
+    # 512-byte verifier limit. LLVM 18 matches upstream's tested clang matrix.
+    llvmPackages_18.clang-unwrapped
+    bpftools
+  ];
+
+  buildInputs = [
+    libbpf
+    elfutils
+    zlib
+    zstd # elfutils' libelf.pc requires libzstd
+    linuxHeaders # asm-generic/* UAPI headers for the BPF object
+  ];
+
+  # Unwrapped clang has no default system-header search path; hand it the kernel
+  # UAPI headers. The userspace C++ build uses the normal stdenv cc.
+  env.CPATH = "${linuxHeaders}/include";
+
+  cmakeFlags = [
+    # Pre-generated CO-RE header (upstream ships one) => hermetic BPF build with
+    # no /sys/kernel/btf dependency.
+    (lib.cmakeFeature "VMLINUX_H" "${finalAttrs.src}/packaging/nix/vmlinux.x86_64.h")
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "ENABLE_RUST_PARSER_LINK" false)
+    (lib.cmakeBool "STATIC_LIBBPF" false)
+  ];
+
+  # Upstream installs two system-config files to absolute /etc paths; redirect
+  # them under $out for a hermetic install.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'DESTINATION /etc/default' 'DESTINATION ${placeholder "out"}/etc/default' \
+      --replace-fail 'DESTINATION /etc/aegisbpf' 'DESTINATION ${placeholder "out"}/etc/aegisbpf'
+  '';
+
+  meta = {
+    description = "BPF-LSM runtime security agent with race-free in-kernel enforcement";
+    homepage = "https://github.com/ErenAri/Aegis-BPF";
+    changelog = "https://github.com/ErenAri/Aegis-BPF/blob/${finalAttrs.src.rev}/docs/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ erenari ];
+    mainProgram = "aegisbpf";
+    platforms = [ "x86_64-linux" ];
+  };
+})
