From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prmers: init at 4.15.35-alpha
Date: Sun, 14 Dec 2025 18:35:31 +0000
Message-ID: <470814.patch.b7cdbc9b7628@nixpkgs.nixlore.dev>
In-Reply-To: <470814@nixpkgs.nixlore.dev>
References: <470814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470814/commits/b7cdbc9b7628f4a429fd5ee58c577cc6727b5be9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41f8e4e78d3d82a29f43d9d5f4b4b8ac68387238)
---
 pkgs/by-name/pr/prmers/package.nix | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/pr/prmers/package.nix

diff --git a/pkgs/by-name/pr/prmers/package.nix b/pkgs/by-name/pr/prmers/package.nix
new file mode 100644
index 000000000000..d412b811d699
--- /dev/null
+++ b/pkgs/by-name/pr/prmers/package.nix
@@ -0,0 +1,60 @@
+{
+  curl,
+  fetchFromGitHub,
+  gmp,
+  lib,
+  ocl-icd,
+  opencl-headers,
+  stdenv,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prmers";
+  version = "4.15.35-alpha";
+
+  src = fetchFromGitHub {
+    owner = "cherubrock-seb";
+    repo = "PrMers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LAbWyz1FT9Zza4gewgKeMvQt8rwkfBhHRWBGpN+DIXE=";
+  };
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    curl
+    gmp
+    ocl-icd
+    opencl-headers
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    make install PREFIX=$out KERNEL_PATH=$out/bin/kernels
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "-v";
+
+  meta = {
+    description = "GPU-accelerated Mersenne primality testing";
+    longDescription = ''
+      PrMers is a high-performance GPU application for Lucas–Lehmer (LL), PRP, and P-1 testing of Mersenne numbers.
+         It uses OpenCL and integer NTT/IBDWT kernels and is built for long, reliable runs with checkpointing and PrimeNet submission.
+    '';
+    homepage = "https://github.com/cherubrock-seb/PrMers";
+    downloadPage = "https://github.com/cherubrock-seb/PrMers/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ dstremur ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "prmers";
+  };
+})
