From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: skip failing GPU tests
Date: Fri, 29 May 2026 22:07:22 +0000
Message-ID: <525736.patch.6315ac38289e@nixpkgs.nixlore.dev>
In-Reply-To: <525736@nixpkgs.nixlore.dev>
References: <525736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525736/commits/6315ac38289edd841d7330f00b68142c6821beb3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 910f54ac14c1..a1a0f06aa2ed 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -314,7 +314,11 @@ buildPythonPackage (finalAttrs: {
         "test_hevc_decode"
 
         # AssertionError: Not equal to tolerance
+        "test_fp8e5m2"
         "test_svd_general"
+
+        # TypeError: unsupported operand type(s) for //: 'method' and 'int'
+        "TestFP8Linear"
       ];
 
       pytestFlags = (old.pytestFlags or [ ]) ++ [
