From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.vllm: fix build with newer CUTLASS
Date: Sat, 10 Oct 2026 18:38:16 +0000
Message-ID: <572573.patch.adbbe4e4bceb@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/adbbe4e4bceb98b381f15d74bc884ee80bdb046a
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Deepseek V4.1 Flash (Pi)
---
 pkgs/development/python-modules/vllm/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 8b14479fa0c3..fb2176a42f88 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -267,6 +267,16 @@ let
         url = "https://github.com/Dao-AILab/flash-attention/commit/dad67c88d4b6122c69d0bed1cebded0cded71cea.patch";
         hash = "sha256-JSgXWItOp5KRpFbTQj/cZk+Tqez+4mEz5kmH5EUeQN4=";
       })
+      # fix build with newer CUTLASS
+      (fetchpatch {
+        url = "https://github.com/Dao-AILab/flash-attention/commit/e26dd28e487117ee3e6bc4908682f41f31e6f83a.patch";
+        hash = "sha256-NkCEowXSi+tiWu74Qt+VPKKavx0H9JeteovSJKToK9A=";
+      })
+      # fix build with newer CUTLASS
+      (fetchpatch {
+        url = "https://github.com/Dao-AILab/flash-attention/commit/c75d019dea9d910312974417bc28f190dfdda6d9.patch";
+        hash = "sha256-1cPuB1nF2Oi8bAkfgxx2tkeHB03ICQjn9SZ+ssnKDkI=";
+      })
     ];
 
     dontConfigure = true;
