From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deep-gemm: fix build
Date: Sun, 25 Oct 2026 21:08:16 +0000
Message-ID: <578978.patch.c276e991d67c@nixpkgs.nixlore.dev>
In-Reply-To: <578978@nixpkgs.nixlore.dev>
References: <578978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578978/commits/c276e991d67c76f3b2a200fd6321551691ff8b3b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deep-gemm/default.nix      | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/deep-gemm/default.nix b/pkgs/development/python-modules/deep-gemm/default.nix
index ff203dbaf8ee..d26d4ce8f2e0 100644
--- a/pkgs/development/python-modules/deep-gemm/default.nix
+++ b/pkgs/development/python-modules/deep-gemm/default.nix
@@ -69,14 +69,23 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     })
   ];
 
-  # Upstream hardcodes `__version__ = '2.1.1'` in `deep_gemm/__init__.py`, which does not match the
-  # release tag and fails the metadata check.
-  postPatch = ''
-    substituteInPlace deep_gemm/__init__.py \
-      --replace-fail \
-        "__version__ = '2.1.1'" \
-        "__version__ = '${finalAttrs.version}'"
-  '';
+  postPatch =
+    # Upstream hardcodes `__version__ = '2.1.1'` in `deep_gemm/__init__.py`, which does not match the
+    # release tag and fails the metadata check.
+    ''
+      substituteInPlace deep_gemm/__init__.py \
+        --replace-fail \
+          "__version__ = '2.1.1'" \
+          "__version__ = '${finalAttrs.version}'"
+    ''
+    # torch >= 2.14 headers require C++20, while setup.py builds the host extension as C++17.
+    # The JIT-compiled kernels already default to C++20.
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          "'-std=c++17'" \
+          "'-std=c++20'"
+    '';
 
   env = {
     # Do not append a `+local` revision to the version (no git repository available)
