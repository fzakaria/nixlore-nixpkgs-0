From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] immich-machine-learning: patch tests for OpenVINO EP
Date: Wed, 03 Jun 2026 20:03:52 +0000
Message-ID: <527714.patch.fe0ea8e9c2ed@nixpkgs.nixlore.dev>
In-Reply-To: <527714@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714/commits/fe0ea8e9c2edd5fa64f9dc13795742cb21e227b6
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-machine-learning/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 9c968802d3fd..d562c395af1a 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch2,
   immich,
   python3,
   nixosTests,
@@ -16,6 +17,15 @@ python.pkgs.buildPythonApplication rec {
   src = "${immich.src}/machine-learning";
   pyproject = true;
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix_tests_with_openvino_ep.patch";
+      relative = "machine-learning";
+      url = "https://github.com/immich-app/immich/commit/7f611d90317d75ac3d75adf428f367376171e106.patch?full_index=1";
+      hash = "sha256-dntL5AZS3VIp7++yUec4HWIdtwltrnIePNFPJaiZdy4=";
+    })
+  ];
+
   pythonRelaxDeps = [
     "huggingface-hub"
     "insightface"
