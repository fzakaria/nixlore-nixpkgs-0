From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] migraphx: Backport quantize_bf16 C api
Date: Fri, 10 Oct 2025 07:27:55 +0000
Message-ID: <450587.patch.5b3f852e229a@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587/commits/5b3f852e229a8ad0c59f1ed83526a88905978100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/migraphx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/migraphx/default.nix b/pkgs/development/rocm-modules/6/migraphx/default.nix
index 723e987c829b..98ebed7c916c 100644
--- a/pkgs/development/rocm-modules/6/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/6/migraphx/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   pkg-config,
   cmake,
@@ -79,6 +80,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./msgpack-6-compat.patch
+    # Backport "Add quantize_bf16 to C api output"
+    # Required for onnxruntime 1.23+
+    (fetchpatch {
+      url = "https://github.com/ROCm/AMDMIGraphX/commit/f33afac654dfc4558f4d9867c2d28a2d98cf49b4.patch";
+      hash = "sha256-5O4UanmyhQ9Te830SISaquM4TdG/gEY3wfWSaU/cS30=";
+    })
   ];
 
   nativeBuildInputs = [
