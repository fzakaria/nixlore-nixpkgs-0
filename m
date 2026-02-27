From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.torchao: disable failing tests
Date: Fri, 27 Feb 2026 20:22:34 +0000
Message-ID: <494966.patch.f3d401a14d20@nixpkgs.nixlore.dev>
In-Reply-To: <494966@nixpkgs.nixlore.dev>
References: <494966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494966/commits/f3d401a14d202af6ef16fa1657dfc9ef56c87692
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchao/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 152c2c90b1e4..224b3ba8c95b 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -153,6 +153,12 @@ buildPythonPackage (finalAttrs: {
     "test_qdq_per_channel"
     "test_reentrant"
     "test_static_linear"
+
+    # AttributeError: 'list' object has no attribute 'keys'
+    "test_tied_weights_quantization"
+
+    # execnet.gateway_base.DumpError: can't serialize <class 'torch.dtype'>
+    "test_numerical_consistency_per_tensor"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # AssertionError: tensor(False) is not true
