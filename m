From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.vllm: ignore some unpackaged optional deps
Date: Tue, 08 Dec 2026 12:11:29 +0000
Message-ID: <599214.patch.5a42dc5267d1@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/5a42dc5267d1735b1729cbdccbb9febfe1ea1886
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208121129.xt-30wsC36j363xuB56bDgGsx34V-ib3N-vSbGYpajo@z>

These are both optional and not currently in Nixpkgs, so the python
metadata check fails.

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 pkgs/development/python-modules/vllm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index fbb8af5d736b..b347e3fda923 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -582,6 +582,10 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     # `openai_harmony` module, but with embedded tiktoken vocabularies.
     "oss-harmony"
 
+    # CUDA-only, not packaged in nixpkgs
+    "PyNvVideoCodec"
+    "nvtx"
+
     # ROCm-only, not packaged in nixpkgs
     "mooncake-transfer-engine-rocm"
   ];
