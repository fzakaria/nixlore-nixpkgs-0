From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: align colbert-ai datasets dependency
Date: Thu, 23 Jul 2026 02:43:13 +0000
Message-ID: <544749.patch.77cedd026d25@nixpkgs.nixlore.dev>
In-Reply-To: <544749@nixpkgs.nixlore.dev>
References: <544749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544749/commits/77cedd026d254d57fdfe11c8e9b25aaafd2407a4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

colbert-ai depends on datasets (4.x) but we explicitly depend on
datasets_3, which makes it impossible to install open-webui with
optional-dependencies.all (which is a requirement for its nixos test).

Pin colbert-ai to datasets_3 too.
---
 pkgs/by-name/op/open-webui/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 68fee5e38585..23a0814031da 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -17,6 +17,12 @@ let
     hash = "sha256-SP5Huefj35PHvVzqS8R/DGSBci/hCHoueEb5RupGVqY=";
   };
 
+  # we need datasets_3 for SpeechT5 embeddings
+  datasets = python3Packages.datasets_3;
+  colbert-ai = python3Packages.colbert-ai.override {
+    inherit datasets;
+  };
+
   frontend = buildNpmPackage rec {
     pname = "open-webui-frontend";
     inherit version src;
@@ -102,7 +108,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       chardet
       chromadb
       cryptography
-      datasets_3
+      datasets
       ddgs
       docx2txt
       einops
