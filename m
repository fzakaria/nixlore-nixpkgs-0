From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.torch: fix Inductor's "is not comparable" crash after loop merging
Date: Fri, 20 Nov 2026 03:52:48 +0000
Message-ID: <590726.patch.00606eef8510@nixpkgs.nixlore.dev>
In-Reply-To: <590726@nixpkgs.nixlore.dev>
References: <590726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590726/commits/00606eef8510ad702667cfd7a29a8730ab3fb628
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cat wraps each input's offset in an index in Identity. When Inductor's
merge_loops then substitutes an integer for the loop variable, a clamped
index such as Max(0, -1 + Identity(p0 - 1)) becomes
Max(0, -1 + Identity(-1)), which SymPy can't compare, so Max raises
"The argument '-1 + ((-1))' is not comparable" and torch.compile fails
(seen with TorchBench's hf_T5_generate):
https://github.com/pytorch/pytorch/issues/200379

2.15.0's Identity has no eval, so it is affected. Apply
https://github.com/pytorch/pytorch/pull/202487 (still open), which makes
Identity of an Integer evaluate to the integer itself.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/torch/source/default.nix            | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index f66a6b504728..ad4d9853916b 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -365,6 +365,16 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   patches = [
     ./clang19-template-warning.patch
+
+    # Inductor's loop merging can substitute an integer into an index holding `Identity(p)` (cat wraps its inputs'
+    # offsets in Identity), leaving e.g. `-1 + Identity(-1)`, which SymPy can't compare, so Min/Max raise
+    # "The argument ... is not comparable": https://github.com/pytorch/pytorch/issues/200379
+    # https://github.com/pytorch/pytorch/pull/202487 (unmerged)
+    (fetchpatch {
+      name = "inductor-identity-integer.patch";
+      url = "https://github.com/pytorch/pytorch/commit/2e2fae835f1c0b67085c9765bc6c6b888fc0c27b.patch";
+      hash = "sha256-TVBhRKfhymXWV5+AZGrDw21s0jr+N3sIAMx71wxSHds=";
+    })
   ]
   ++ lib.optionals cudaSupport [
     ./fix-cmake-cuda-toolkit.patch
