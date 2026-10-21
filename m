From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openblas: backport patches to fix racey buffer overflow
Date: Wed, 21 Oct 2026 17:47:21 +0000
Message-ID: <576934.patch.65154790b926@nixpkgs.nixlore.dev>
In-Reply-To: <576934@nixpkgs.nixlore.dev>
References: <576934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576934/commits/65154790b926fcd4e5268b4fce67839702db9d93
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/openblas/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 08c2ee33c748..d7f22c54dbcb 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -189,6 +189,23 @@ stdenv.mkDerivation (finalAttrs: {
     # INCLUDEDIR already fixed in upstream HEAD & significant refactor
     # to config gen so not PRing changes
     ./cmake-include-fixes.patch
+
+    # Patches to fix racey buffer overflow in ~64 or more threads
+    (fetchpatch {
+      name = "centralize-buffer-release-bookkeeping.patch";
+      url = "https://github.com/OpenMathLib/OpenBLAS/commit/95120da710e8ca28d7e6a896fd82cf1cdb0a07ad.patch";
+      hash = "sha256-/6BhcVGDkrBgfwaMsOqvlZ03/cyIBNmGT84KYDLEcKY=";
+    })
+    (fetchpatch {
+      name = "avoid-possible-hang-on-windows-by-introspecting-shutdown-state.patch";
+      url = "https://github.com/OpenMathLib/OpenBLAS/commit/b8d83a72f4e12650e1c790bb43badcfb6e917875.patch";
+      hash = "sha256-vIRI5ByW2IcSrQUiOJVd1Ngwusw9UUh+NLK5e9AVOxE=";
+    })
+    (fetchpatch {
+      name = "fix-the-default-allocator-s-overflow-area.patch";
+      url = "https://github.com/OpenMathLib/OpenBLAS/commit/0c6785998b516b85c0053669cc0c08e9287353fc.patch";
+      hash = "sha256-jfRAn+IdGP5nfPLasYHBDRSu/HG6tKKAcSzb1urjL7Q=";
+    })
   ];
 
   inherit blas64;
