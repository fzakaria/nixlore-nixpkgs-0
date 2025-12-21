From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.causal-conv1d: remove assert in favor of meta.broken
Date: Sun, 21 Dec 2025 21:58:31 +0000
Message-ID: <473094.patch.b57d9f4c232c@nixpkgs.nixlore.dev>
In-Reply-To: <473094@nixpkgs.nixlore.dev>
References: <473094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473094/commits/b57d9f4c232cce6cffffef7b8a3f32f876264627
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixup
---
 .../development/python-modules/causal-conv1d/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
index d4dc4cba2010..8902d04fc0e9 100644
--- a/pkgs/development/python-modules/causal-conv1d/default.nix
+++ b/pkgs/development/python-modules/causal-conv1d/default.nix
@@ -14,9 +14,6 @@
   which,
 }:
 
-assert cudaSupport -> !rocmSupport;
-assert rocmSupport -> !cudaSupport;
-
 buildPythonPackage rec {
   pname = "causal-conv1d";
   version = "1.5.4";
@@ -87,7 +84,9 @@ buildPythonPackage rec {
     description = "Causal depthwise conv1d in CUDA with a PyTorch interface";
     homepage = "https://github.com/Dao-AILab/causal-conv1d";
     license = lib.licenses.bsd3;
-    # The package requires CUDA or ROCm
-    broken = !(cudaSupport || rocmSupport);
+
+    # The package requires either CUDA or ROCm.
+    # It doesn't work without either, nor with both.
+    broken = cudaSupport != rocmSupport;
   };
 }
