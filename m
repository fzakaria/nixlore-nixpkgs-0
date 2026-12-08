From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.vllm: use flashinfer-jit-cache
Date: Tue, 08 Dec 2026 12:11:30 +0000
Message-ID: <599214.patch.4cabbd680d86@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/4cabbd680d862d5ab6e2e9379c40e58cbbfd2974
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208121130.iEaCsr1sSBaCE6qsDUKKxLcwko70hv_qx5Z7n3Co4jo@z>

---
 pkgs/development/python-modules/vllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index b347e3fda923..df64760382fc 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -93,6 +93,7 @@
   # cuda-only
   cupy,
   flashinfer-cubin,
+  flashinfer-jit-cache,
   flashinfer-python,
   nvidia-cudnn-frontend,
   nvidia-ml-py,
@@ -654,6 +655,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ++ lib.optionals cudaSupport [
     cupy
     flashinfer-cubin
+    flashinfer-jit-cache
     flashinfer-python
     nvidia-cudnn-frontend
     nvidia-ml-py
