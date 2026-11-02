From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: fix AOTAutograd input-mutation aliasing
Date: Mon, 02 Nov 2026 19:36:52 +0000
Message-ID: <582373.patch.19d42d5b23fd@nixpkgs.nixlore.dev>
In-Reply-To: <582373@nixpkgs.nixlore.dev>
References: <582373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582373/commits/19d42d5b23fd395af3ada81e0caf6925250b077d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a compiled function returns an input that it mutates in the graph
and also mutates another input whose update AOTAutograd applies after the
graph (a requires-grad tensor changed through .data or .detach(), or a
metadata mutation), the returned input is written into the other input's
output slot. That input then silently gets the wrong value, or copying
it back fails with a size mismatch. TorchBench's tts_angular hits this
when its training step, whose RAdam optimizer updates parameters through
p.data, runs under torch.compile:

  RuntimeError: The size of tensor a (768) must match the size of
  tensor b (40) at non-singleton dimension 1

Apply the upstream fix, https://github.com/pytorch/pytorch/pull/198622
(for https://github.com/pytorch/pytorch/issues/198609), which is in
2.15.0 and applies to 2.14.1 unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/torch/source/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index a1a3ddfbbb0f..bf48e212f0fe 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -316,6 +316,17 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   };
 
   patches = [
+    # AOTAutograd could put an input that is mutated in the graph and returned into the output
+    # slot of another input whose mutation is applied after the graph, which then silently got
+    # the wrong value (or failed with a size mismatch):
+    # https://github.com/pytorch/pytorch/issues/198609
+    # Fixed by https://github.com/pytorch/pytorch/pull/198622, in 2.15.0.
+    (fetchpatch {
+      name = "aot-autograd-input-mutated-in-graph-output-slot.patch";
+      url = "https://github.com/pytorch/pytorch/commit/acae41d5977f889dddf3a7b1b111bd2c9e1a99b3.patch";
+      hash = "sha256-jKXeomQGBxbN3RrUiPoujX+yscCmOVxG0icqaiMWLbQ=";
+    })
+
     ./clang19-template-warning.patch
   ]
   ++ lib.optionals cudaSupport [
