From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Sun, 05 Oct 2025 22:34:42 +0000
Message-ID: <448965.patch.b1cef6ca8d5d@nixpkgs.nixlore.dev>
In-Reply-To: <448965@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965/commits/b1cef6ca8d5dc66099a5f17f26724a1175a0ed72
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- vLLM v0.11.0's FlashMLA kernels for Blackwell (SM100+) GPUs require CUTLASS v4.2.1+ APIs that are not available in the bundled v4.0.0
- Temporarily disable these architectures until upstream upgrades CUTLASS
---
 .../python-modules/vllm/default.nix           | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 4e0e58410621..a65300932ef4 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -200,16 +200,19 @@ let
         "8.9"
         "9.0"
         "9.0a"
-        "10.0"
-        "10.0a"
-        "10.1"
-        "10.1a"
-        "10.3"
-        "10.3a"
-        "12.0"
-        "12.0a"
-        "12.1"
-        "12.1a"
+        # Blackwell (SM100+) capabilities temporarily disabled due to CUTLASS API incompatibility
+        # FlashMLA kernels require CUTLASS v4.2.1+ APIs not available in bundled v4.0.0
+        # TODO: Re-enable when vLLM upgrades CUTLASS (see https://github.com/vllm-project/vllm/pull/24673)
+        # "10.0"
+        # "10.0a"
+        # "10.1"
+        # "10.1a"
+        # "10.3"
+        # "10.3a"
+        # "12.0"
+        # "12.0a"
+        # "12.1"
+        # "12.1a"
       ];
       ptx = lists.map (x: "${x}+PTX") real;
     in
