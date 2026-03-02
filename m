From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.datasets: 4.5.0 -> 4.6.1
Date: Mon, 02 Mar 2026 20:55:06 +0000
Message-ID: <495958.patch.7bb9ad7610e6@nixpkgs.nixlore.dev>
In-Reply-To: <495958@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958/commits/7bb9ad7610e639ed9dc68a366370a2ea1bd6e369
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the new runtime dependency on packaging required by upstream.

https://github.com/huggingface/datasets/releases/tag/4.6.1
---
 pkgs/development/python-modules/datasets/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 9d40ebea0107..6d025923984b 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -13,6 +13,7 @@
   huggingface-hub,
   multiprocess,
   numpy,
+  packaging,
   pandas,
   pyarrow,
   pyyaml,
@@ -22,14 +23,14 @@
 }:
 buildPythonPackage rec {
   pname = "datasets";
-  version = "4.5.0";
+  version = "4.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datasets";
     tag = version;
-    hash = "sha256-K8JqIbYz3ZfT1t1h5dRGCo9kBQp0E+kElqzaw2InaOI=";
+    hash = "sha256-qMPs0su89/6fl2su8/FPJpOlbVpxndJdESt3b7etWmQ=";
   };
 
   build-system = [
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     huggingface-hub
     multiprocess
     numpy
+    packaging
     pandas
     pyarrow
     pyyaml
