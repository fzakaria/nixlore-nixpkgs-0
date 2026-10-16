From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 1.27.1 -> 2.0.0
Date: Fri, 16 Oct 2026 16:44:22 +0000
Message-ID: <574902.patch.4dea41b06427@nixpkgs.nixlore.dev>
In-Reply-To: <574902@nixpkgs.nixlore.dev>
References: <574902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574902/commits/4dea41b0642739e05f3decd97651608ff505f077
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index ab0b014a3498..2f22e478296c 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -6,11 +6,12 @@
   rustPlatform,
   stdenv,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "1.27.1";
+  version = "2.0.0";
 
   __structuredAttrs = true;
 
@@ -18,15 +19,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r3F5IsE0t7vnwnANxWFhNxrP1BAV6oyCDZhsH3jgiCg=";
+    hash = "sha256-6WdDnCzCoOzndHaYhEM7YOeLE9RyJghXaZkw4wbldss=";
   };
 
-  cargoHash = "sha256-8J1wkf3CARi5Jxh1DupSezHLMczwqkFRvZSyCIQsKBA=";
+  cargoHash = "sha256-M7PqzXi3RVqDSoCUQlRfqRNey7/LayMEDLmgTEqcdRQ=";
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
   __darwinAllowLocalNetworking = true;
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   checkFlags = [
     # These tests fail when stdout is a tty, due to ANSI color codes from comfy-table
     "--skip=output::tests::test_table_links_cover_scalar_vertical_and_horizontal_layouts"
