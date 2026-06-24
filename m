From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.torchmd-net: allow test to run without MPS support on darwin
Date: Wed, 24 Jun 2026 19:15:49 +0000
Message-ID: <535046.patch.6507a11a4600@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046/commits/6507a11a46009c66b7310c52f682a8ce2bd188a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchmd-net/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/torchmd-net/default.nix b/pkgs/development/python-modules/torchmd-net/default.nix
index 6eea291ec433..2d1750a5141d 100644
--- a/pkgs/development/python-modules/torchmd-net/default.nix
+++ b/pkgs/development/python-modules/torchmd-net/default.nix
@@ -42,6 +42,13 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # NotImplementedError: The operator 'torchmdnet::warp_neighbor_brute_fwd' is not currently implemented for the MPS device.
+    # As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op.
+    # WARNING: this will be slower than running natively on MPS.
+    PYTORCH_ENABLE_MPS_FALLBACK = true;
+  };
+
   pythonRemoveDeps = [
     # Not a runtime dependency
     "setuptools"
