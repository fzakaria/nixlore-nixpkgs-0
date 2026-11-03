From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.torch: link NCCL dynamically by default
Date: Tue, 03 Nov 2026 23:56:27 +0000
Message-ID: <582897.patch.6704f674b3df@nixpkgs.nixlore.dev>
In-Reply-To: <582897@nixpkgs.nixlore.dev>
References: <582897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582897/commits/6704f674b3df7a2763d5cd5e868280e9fcde9419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torch/source/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 62ab4921b55a..7580af045362 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -25,9 +25,9 @@
   magma-cuda-static,
   # Use the system NCCL as long as we're targeting CUDA on a supported platform.
   useSystemNccl ? (cudaSupport && cudaPackages.nccl.meta.available || rocmSupport),
-  # Set to false to link libnccl.so dynamically (like the PyPI and NGC builds), so that extensions
+  # Link libnccl.so dynamically by default (like the PyPI and NGC builds), so that extensions
   # linking NCCL themselves (e.g. DeepEP) share the same NCCL instance as torch.
-  useStaticNccl ? true,
+  useStaticNccl ? false,
   withNvshmem ? (cudaSupport && cudaPackages.libnvshmem.meta.available),
   withCusparselt ? (cudaSupport && cudaPackages.libcusparse_lt.meta.available),
   withCufile ? (cudaSupport && cudaPackages.libcufile.meta.available),
