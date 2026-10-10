From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.vllm: use flashinfer-jit-cache
Date: Sat, 10 Oct 2026 18:38:19 +0000
Message-ID: <572573.patch.5b418a5dcbb4@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/5b418a5dcbb4b7da591f7f9284966296c8b9874e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 659ea15f62b3..f0def5d1458b 100644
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
@@ -630,6 +631,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ++ lib.optionals cudaSupport [
     cupy
     flashinfer-cubin
+    flashinfer-jit-cache
     flashinfer-python
     nvidia-cudnn-frontend
     nvidia-ml-py
