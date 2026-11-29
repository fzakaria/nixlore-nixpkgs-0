From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino-intel-npu-compiler: mark big-parallel
Date: Sun, 29 Nov 2026 07:57:25 +0000
Message-ID: <594935.patch.a8b614c069a0@nixpkgs.nixlore.dev>
In-Reply-To: <594935@nixpkgs.nixlore.dev>
References: <594935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594935/commits/a8b614c069a0e3c36716765684849e947310a06b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takes 5+ hours to build in a small slot.

(cherry picked from commit 79a43f0edec6e0fb3b326ccd897c228ed73a9543)
---
 pkgs/by-name/op/openvino-intel-npu-compiler/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
index a3313dfc1503..15d5cbb8abcc 100644
--- a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
+++ b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
@@ -111,6 +111,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "OpenVINO Intel NPU Compiler (VPUXCompilerL0)";
     homepage = "https://github.com/openvinotoolkit/npu_compiler";
