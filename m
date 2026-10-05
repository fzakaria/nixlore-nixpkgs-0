From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-bindings.gpuCheck: fix test for cuda 13
Date: Mon, 05 Oct 2026 23:50:25 +0000
Message-ID: <570673.patch.9b1eebd970e2@nixpkgs.nixlore.dev>
In-Reply-To: <570673@nixpkgs.nixlore.dev>
References: <570673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570673/commits/9b1eebd970e2b8247aa059c2850959f79f61905b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://hydra.nixos-cuda.org/build/1038234/step/1/log
tests/test_graphics_apis.py:10: in <module>
    import pyglet
E   ModuleNotFoundError: No module named 'pyglet'

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/cuda-bindings/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-bindings/default.nix b/pkgs/development/python-modules/cuda-bindings/default.nix
index af6d29b6c9db..74c8fd12a55a 100644
--- a/pkgs/development/python-modules/cuda-bindings/default.nix
+++ b/pkgs/development/python-modules/cuda-bindings/default.nix
@@ -23,6 +23,7 @@
   pytest-benchmark,
   pytestCheckHook,
   util-linux,
+  pyglet,
 
   # passthru
   cuda-bindings,
@@ -188,6 +189,7 @@ buildPythonPackage (finalAttrs: {
     # some tests
     cuda-pathfinder
 
+    pyglet
     pytest-benchmark
     util-linux # findmnt
   ];
