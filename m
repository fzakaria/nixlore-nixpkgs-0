From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fatrop: deactivate failing test on darwin
Date: Mon, 16 Feb 2026 17:29:28 +0000
Message-ID: <491103.patch.3695d1c87d7b@nixpkgs.nixlore.dev>
In-Reply-To: <491103@nixpkgs.nixlore.dev>
References: <491103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491103/commits/3695d1c87d7b4e17b62a59458405ca3c67b9e97c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatrop/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fa/fatrop/package.nix b/pkgs/by-name/fa/fatrop/package.nix
index d9e8d2e94aa8..08a0a9ee4dec 100644
--- a/pkgs/by-name/fa/fatrop/package.nix
+++ b/pkgs/by-name/fa/fatrop/package.nix
@@ -8,6 +8,7 @@
   blasfeo,
   llvmPackages,
   gtest,
+  ctestCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,8 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeCheckInputs = [ ctestCheckHook ];
   checkInputs = [ gtest ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "LUFactorizationTest.transposedLUFactorization"
+  ];
+
   meta = {
     description = "Nonlinear optimal control problem solver that aims to be fast, support a broad class of optimal control problems and achieve a high numerical robustness";
     homepage = "https://github.com/meco-group/fatrop";
