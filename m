From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catalyst: disable abi test on x86_64-darwin
Date: Thu, 09 Oct 2025 10:40:12 +0000
Message-ID: <450241.patch.eebf227b5fe7@nixpkgs.nixlore.dev>
In-Reply-To: <450241@nixpkgs.nixlore.dev>
References: <450241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450241/commits/eebf227b5fe741c738b2af7f448e43ddc8eb0dfe
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catalyst/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index ad433092bc2a..b0e0c1ca8c52 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -75,10 +75,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ ctestCheckHook ] ++ lib.optional mpiSupport mpiCheckPhaseHook;
 
-  disabledTests = lib.optionals fortranSupport [
-    # unexpected fortran binding symbol *__iso_c_binding_C_ptr
-    "catalyst-abi-nm"
-  ];
+  disabledTests =
+    lib.optionals (fortranSupport || stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64)
+      [
+        # unexpected fortran binding symbol *__iso_c_binding_C_ptr
+        # unexpected symbol in libc++ from darwin sdk
+        "catalyst-abi-nm"
+      ];
 
   pythonImportsCheck = [ "catalyst" ];
 
