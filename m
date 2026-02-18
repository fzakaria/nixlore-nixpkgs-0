From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlkit: also install smltojs
Date: Wed, 18 Feb 2026 10:14:58 +0000
Message-ID: <491717.patch.5f0e268db028@nixpkgs.nixlore.dev>
In-Reply-To: <491717@nixpkgs.nixlore.dev>
References: <491717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491717/commits/5f0e268db028a14d1fb71971e3ed3d6ec615c857
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

smltojs is a part of MLKit that must be installed explicitly by passing extra
targets to make, but there is no reason not to do it by default.
---
 pkgs/by-name/ml/mlkit/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ml/mlkit/package.nix b/pkgs/by-name/ml/mlkit/package.nix
index 2bd381fdd2f4..68fe4302198d 100644
--- a/pkgs/by-name/ml/mlkit/package.nix
+++ b/pkgs/by-name/ml/mlkit/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
   buildFlags = [
     "mlkit"
     "mlkit_libs"
+    "smltojs"
+    "smltojs_basislibs"
+  ];
+
+  installTargets = [
+    "install"
+    "install_smltojs"
   ];
 
   doCheck = true;
