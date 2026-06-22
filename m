From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-ofi-nccl: init at 1.19.2
Date: Mon, 22 Jun 2026 14:15:11 +0000
Message-ID: <534262.patch.3452a6a0a606@nixpkgs.nixlore.dev>
In-Reply-To: <534262@nixpkgs.nixlore.dev>
References: <534262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534262/commits/3452a6a0a6067150c83bf7a87c3463f38bb9f6d6
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 71 ++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/aw/aws-ofi-nccl/package.nix

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
new file mode 100644
index 000000000000..0c8f076882df
--- /dev/null
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  autoAddDriverRunpath,
+  autoreconfHook,
+  numactl,
+  libuuid,
+  rdma-core,
+  libfabric,
+  hwloc,
+  cudaPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aws-ofi-nccl";
+  version = "1.19.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "aws-ofi-nccl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1gPIuZzS53cMRckiBkRRzMw3RzoAvu3v0xzt0rwyysk=";
+  };
+
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    numactl
+    libuuid
+    rdma-core
+    libfabric
+    hwloc
+  ]
+  ++ (with cudaPackages; [
+    cuda_cudart
+    nccl
+  ]);
+
+  postPatch = ''
+    patchShebangs m4
+    echo "$version" > .release_version
+  '';
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = [
+    "--enable-platform-aws"
+    "--with-cuda=${cudaPackages.cuda_nvcc}"
+    "--with-libfabric=${libfabric}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "This is a plugin which lets EC2 developers use libfabric as network provider while running NCCL applications";
+    homepage = "https://github.com/aws/aws-ofi-nccl";
+    changelog = "https://github.com/aws/aws-ofi-nccl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+    platforms = lib.platforms.all;
+  };
+})
