From: "Gregory Baranski" <g@gbaranski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] immich-machine-learning: 2.7.5 -> 3.0.0
Date: Thu, 02 Jul 2026 20:28:51 +0000
Message-ID: <537930.patch.42a5b792917c@nixpkgs.nixlore.dev>
In-Reply-To: <537930@nixpkgs.nixlore.dev>
References: <537930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537930/commits/42a5b792917c3a1db402270afc611b3ceb412a60
X-GitHub-Login: gbaranski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop fix_tests_with_openvino_ep.patch: the upstream commit it backported
(immich-app/immich@7f611d9) is part of 3.0.0, so the patch no longer
applies. The ML pytest suite passes without it.

Co-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index d562c395af1a..9c968802d3fd 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchpatch2,
   immich,
   python3,
   nixosTests,
@@ -17,15 +16,6 @@ python.pkgs.buildPythonApplication rec {
   src = "${immich.src}/machine-learning";
   pyproject = true;
 
-  patches = [
-    (fetchpatch2 {
-      name = "fix_tests_with_openvino_ep.patch";
-      relative = "machine-learning";
-      url = "https://github.com/immich-app/immich/commit/7f611d90317d75ac3d75adf428f367376171e106.patch?full_index=1";
-      hash = "sha256-dntL5AZS3VIp7++yUec4HWIdtwltrnIePNFPJaiZdy4=";
-    })
-  ];
-
   pythonRelaxDeps = [
     "huggingface-hub"
     "insightface"
