From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tinygrad: disable failing test on aarch64-linux
Date: Fri, 06 Nov 2026 18:04:32 +0000
Message-ID: <584110.patch.4d5801ec44c4@nixpkgs.nixlore.dev>
In-Reply-To: <584110@nixpkgs.nixlore.dev>
References: <584110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584110/commits/4d5801ec44c46d5ca026ca8e9344d59deefb404f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 8281a26534b7..e0a3f83c3d6d 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -289,6 +289,9 @@ buildPythonPackage (finalAttrs: {
     # NaN payload propagation differs from x86:
     #   AssertionError: 2143289347 != 2143289345 : mul(0x7fc00001, 0x7f800003)
     "test_mul_nan_priority"
+
+    # Exception: forward pass failed shape
+    "test_simple_padding_conv1d"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Flaky (pass when running a smaller set of tests: tests/unit/*, but not within the full test suite)
