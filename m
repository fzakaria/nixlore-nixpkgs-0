From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.vllm: ignore flash-attn Python version check
Date: Tue, 08 Dec 2026 12:11:35 +0000
Message-ID: <599214.patch.b785b4e96960@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/b785b4e969608ae7c637168aa9e41ecb0cb53d65
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same substitution is done at top-level vLLM for the same reason.
---
 pkgs/development/python-modules/vllm/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index c119bb63e881..9b4cef70e0da 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -281,6 +281,15 @@ let
       })
     ];
 
+    # Ignore the python version check because it hard-codes minor versions and
+    # is often out-of-date
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'set(PYTHON_SUPPORTED_VERSIONS' \
+          'set(PYTHON_SUPPORTED_VERSIONS "${lib.versions.majorMinor python.version}"'
+    '';
+
     dontConfigure = true;
 
     # vllm-flash-attn normally relies on `git submodule update` to fetch cutlass and composable_kernel
