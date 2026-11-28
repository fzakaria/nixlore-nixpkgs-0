From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino-intel-npu-compiler: mark big-parallel
Date: Sat, 28 Nov 2026 12:54:25 +0000
Message-ID: <594561.patch.79a43f0edec6@nixpkgs.nixlore.dev>
In-Reply-To: <594561@nixpkgs.nixlore.dev>
References: <594561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594561/commits/79a43f0edec6e0fb3b326ccd897c228ed73a9543
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takes 5+ hours to build in a small slot.
---
 pkgs/by-name/op/openvino-intel-npu-compiler/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
index a9cb408d10ad..908d64dc9b59 100644
--- a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
+++ b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
@@ -111,6 +111,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "OpenVINO Intel NPU Compiler (VPUXCompilerL0)";
     homepage = "https://github.com/openvinotoolkit/npu_compiler";
