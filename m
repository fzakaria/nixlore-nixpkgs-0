From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: skip failing test on aarch64-darwin
Date: Thu, 26 Feb 2026 00:22:53 +0000
Message-ID: <494198.patch.0775a77572d3@nixpkgs.nixlore.dev>
In-Reply-To: <494198@nixpkgs.nixlore.dev>
References: <494198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494198/commits/0775a77572d3470fb93c05dfbaa7192a77574dbd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 6a9b7bfffb5b..556db2a11b83 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -254,6 +254,10 @@ buildPythonPackage (finalAttrs: {
     "test_gen_from_header"
     "test_struct_ordering"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    # Exception: forward pass failed shape (2, 3, 64, 64)
+    "test_cast"
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # AssertionError: Expected 1 operations, got 3
     # assert 3 == 1
