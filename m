From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onnxruntime: enable separate debug info
Date: Mon, 05 Jan 2026 15:33:14 +0000
Message-ID: <477186.patch.e9d9ad55f67a@nixpkgs.nixlore.dev>
In-Reply-To: <477186@nixpkgs.nixlore.dev>
References: <477186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477186/commits/e9d9ad55f67aa11cfdeb6c4b200f568d07f91d26
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires enabling structured attrs due to the use of
disallowedRequisites.
---
 pkgs/by-name/on/onnxruntime/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index bd9e9242239b..f376bd903847 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -211,6 +211,8 @@ effectiveStdenv.mkDerivation rec {
   ]
   ++ lib.optionals pythonSupport [ "dist" ];
 
+  separateDebugInfo = true;
+
   enableParallelBuilding = true;
 
   cmakeDir = "../cmake";
@@ -333,6 +335,8 @@ effectiveStdenv.mkDerivation rec {
   '';
   disallowedRequisites = lib.optionals cudaSupport [ (lib.getBin cuda_nvcc) ];
 
+  __structuredAttrs = true;
+
   passthru = {
     inherit cudaSupport cudaPackages ncclSupport; # for the python module
     inherit protobuf;
