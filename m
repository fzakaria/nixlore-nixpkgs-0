From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.vllm: ignore some unpackaged optional deps
Date: Sat, 10 Oct 2026 18:38:18 +0000
Message-ID: <572573.patch.4ea7c136d091@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/4ea7c136d09186aa223232e6a884171ee1869beb
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are both optional and not currently in Nixpkgs, so the python
metadata check fails.

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 pkgs/development/python-modules/vllm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index fb2176a42f88..659ea15f62b3 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -558,6 +558,10 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     # `openai_harmony` module, but with embedded tiktoken vocabularies.
     "oss-harmony"
 
+    # CUDA-only, not packaged in nixpkgs
+    "PyNvVideoCodec"
+    "nvtx"
+
     # ROCm-only, not packaged in nixpkgs
     "mooncake-transfer-engine-rocm"
   ];
