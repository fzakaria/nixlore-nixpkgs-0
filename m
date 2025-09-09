From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvino: test ssdlite_mobilnet_v2 model conversion
Date: Tue, 09 Sep 2025 12:32:11 +0000
Message-ID: <441450.patch.339b52b887f7@nixpkgs.nixlore.dev>
In-Reply-To: <441450@nixpkgs.nixlore.dev>
References: <441450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441450/commits/339b52b887f7bae55f4dae9ee6cd20960a37c166
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigate/package.nix  | 2 +-
 pkgs/by-name/op/openvino/package.nix | 7 +++++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 6e4a4fec549b..64fc9e352c0f 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -255,7 +255,7 @@ python3Packages.buildPythonApplication rec {
 
   passthru = {
     web = frigate-web;
-    inherit python;
+    inherit python ssdlite_mobilenet_v2_coco-openvino;
     pythonPath = (python3Packages.makePythonPath dependencies) + ":${frigate}/${python.sitePackages}";
     tests = {
       inherit (nixosTests) frigate;
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index f8225cec2b56..c72432ad3310 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -30,6 +30,9 @@
   snappy,
   tbb_2022,
   cudaPackages,
+
+  # tests
+  frigate,
 }:
 
 let
@@ -177,6 +180,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  passthru.tests = {
+    inherit (frigate) ssdlite_mobilenet_v2_coco-openvino;
+  };
+
   meta = with lib; {
     changelog = "https://github.com/openvinotoolkit/openvino/releases/tag/${src.tag}";
     description = "Open-source toolkit for optimizing and deploying AI inference";
