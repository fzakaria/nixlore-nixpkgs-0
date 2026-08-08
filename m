From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: align colbert-ai datasets dependency
Date: Sat, 08 Aug 2026 12:19:52 +0000
Message-ID: <550469.patch.5b45cdecadfd@nixpkgs.nixlore.dev>
In-Reply-To: <550469@nixpkgs.nixlore.dev>
References: <550469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550469/commits/5b45cdecadfdfe33d86104fd4ed0f6648ac288c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

colbert-ai depends on datasets (4.x) but we explicitly depend on
datasets_3, which makes it impossible to install open-webui with
optional-dependencies.all (which is a requirement for its nixos test).

Pin colbert-ai to datasets_3 too.

(cherry picked from commit 77cedd026d254d57fdfe11c8e9b25aaafd2407a4)
---
 pkgs/by-name/op/open-webui/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 4ae3ab31a869..464544cc10f2 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -18,6 +18,12 @@ let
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
@@ -107,7 +113,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       chardet
       chromadb
       cryptography
-      datasets_3
+      datasets
       ddgs
       docx2txt
       einops
