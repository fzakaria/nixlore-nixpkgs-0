From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! python3Packages.pybind11: attemps to fix circular dependencies
Date: Sat, 04 Oct 2025 14:55:19 +0000
Message-ID: <448553.patch.c044bfa38fb1@nixpkgs.nixlore.dev>
In-Reply-To: <448553@nixpkgs.nixlore.dev>
References: <448553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448553/commits/c044bfa38fb1444efc9ca63a7ca7697fe280fa3c
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e50f2d8fa058..f5873386ffc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16423,9 +16423,8 @@ self: super: with self; {
   scikit-build = callPackage ../development/python-modules/scikit-build { };
 
   scikit-build-core = callPackage ../development/python-modules/scikit-build-core { };
-  scikit-build-core-no-test =
-    (callPackage ../development/python-modules/scikit-build-core { pybind11 = null; }).overrideAttrs
-      (finalAttrs: previousAttrs: { doTest = false; });
+  scikit-build-core-no-test = (scikit-build-core.override { pybind11 = null; }).overrideAttrs
+      { doCheck = false; };
 
   scikit-fmm = callPackage ../development/python-modules/scikit-fmm { };
 
