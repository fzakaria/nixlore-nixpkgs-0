From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vship: init at 4.0.2
Date: Sat, 20 Dec 2025 15:32:45 +0000
Message-ID: <472730.patch.ff52b63e29b1@nixpkgs.nixlore.dev>
In-Reply-To: <472730@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730/commits/ff52b63e29b1f2389270d5b267a605d6aa9a2f49
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vship/default.nix |  5 ++
 pkgs/development/libraries/vship/vship.nix   | 62 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/libraries/vship/default.nix
 create mode 100644 pkgs/development/libraries/vship/vship.nix

diff --git a/pkgs/development/libraries/vship/default.nix b/pkgs/development/libraries/vship/default.nix
new file mode 100644
index 000000000000..2d2f8a39f60a
--- /dev/null
+++ b/pkgs/development/libraries/vship/default.nix
@@ -0,0 +1,5 @@
+{ callPackage, stdenv }:
+{
+  rocm = callPackage ./vship.nix { gpuBackend = "rocm"; };
+  cuda = callPackage ./vship.nix { gpuBackend = "cuda"; };
+}
diff --git a/pkgs/development/libraries/vship/vship.nix b/pkgs/development/libraries/vship/vship.nix
new file mode 100644
index 000000000000..f0b02477b5ad
--- /dev/null
+++ b/pkgs/development/libraries/vship/vship.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  rocmPackages,
+  cudaPackages,
+  autoAddDriverRunpath,
+  pkg-config,
+  ffms,
+  ffmpeg-headless,
+  gpuBackend ? "rocm",
+}:
+# vship needs a valid GPU backend
+assert builtins.elem gpuBackend [
+  "cuda"
+  "rocm"
+];
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "vship";
+  version = "4.0.2";
+
+  src = fetchFromGitHub {
+    owner = "Line-fr";
+    repo = "Vship";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-enRdz0oryvERGYKpymKJLmtxThXR0NFkiinvkNAVxi0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optional (gpuBackend == "rocm") rocmPackages.clr
+  ++ lib.optionals (gpuBackend == "cuda") [
+    cudaPackages.cuda_nvcc
+    cudaPackages.cuda_cudart
+    autoAddDriverRunpath
+  ];
+
+  buildInputs = [
+    ffms
+    ffmpeg-headless
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  buildFlags =
+    lib.optional (gpuBackend == "rocm") "buildall"
+    ++ lib.optional (gpuBackend == "cuda") "buildcudaall";
+
+  meta = {
+    description = "High-performance Library for GPU-accelerated visual fidelity metrics";
+    longDescription = "Easy to use high-performance Library for GPU-accelerated visual fidelity metrics with SSIMULACRA2, Butteraugli & CVVDP";
+    homepage = "https://github.com/Line-fr/Vship";
+    changelog = "https://github.com/Line-fr/Vship/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      armelclo
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1ad51ba358c..3023ae35b5c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8459,6 +8459,8 @@ with pkgs;
   # See: https://github.com/vllm-project/vllm/issues/12083
   vllm = with python312Packages; toPythonApplication vllm;
 
+  vship = recurseIntoAttrs (import ../development/libraries/vship { inherit callPackage stdenv; });
+
   vte-gtk4 = vte.override {
     gtkVersion = "4";
   };
