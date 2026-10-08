From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opensubdiv: fix on CUDA 13
Date: Thu, 08 Oct 2026 13:16:19 +0000
Message-ID: <571724.patch.d88a6cd7f1de@nixpkgs.nixlore.dev>
In-Reply-To: <571724@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724/commits/d88a6cd7f1de6afa55c80f17432bdcb1f9185c3a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensubdiv/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index f989491ec4e3..abcfd764bfa6 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -44,6 +44,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ./cmake-config.patch
   ];
 
+  # cudaThreadSynchronize was deprecated and removed in CUDA 13
+  postPatch = lib.optionalString cudaSupport ''
+    substituteInPlace opensubdiv/osd/cudaEvaluator.cpp \
+      --replace-fail \
+        "cudaThreadSynchronize" \
+        "cudaDeviceSynchronize"
+  '';
+
   outputs = [
     "out"
     "dev"
