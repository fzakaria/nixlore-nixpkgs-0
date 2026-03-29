From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 1.0.68 -> 1.0.69
Date: Sun, 29 Mar 2026 21:53:20 +0000
Message-ID: <504824.patch.9c45817acc36@nixpkgs.nixlore.dev>
In-Reply-To: <504824@nixpkgs.nixlore.dev>
References: <504824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504824/commits/9c45817acc36ef7d8f53eb8fa95a3eaf8d3cf781
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exo-explore/exo/compare/v1.0.68...v1.0.69

Changelog: https://github.com/exo-explore/exo/releases/tag/v1.0.69
---
 pkgs/by-name/ex/exo/package.nix | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 4e2490011ad4..2e867e5377b8 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -18,18 +18,18 @@
   nix-update-script,
 }:
 let
-  version = "1.0.68";
+  version = "1.0.69";
   src = fetchFromGitHub {
     name = "exo";
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-ryaz68vXS/SjPxGsWxtUSlzZrLBxV1tbBmJVraZu3RI=";
+    hash = "sha256-xHEvjztTSDMwfxdNt16Yo/hX1Fhpwz/zF7mnQsIOteY=";
   };
 
   python = python3.override {
     packageOverrides = _final: prev: {
-      # https://github.com/exo-explore/exo/blob/ba611f9cd0e21d3e63e2327b18fbc888fd085269/pyproject.toml#L67
+      # https://github.com/exo-explore/exo/blob/v1.0.69/pyproject.toml#L63
       mlx = prev.mlx.overridePythonAttrs (old: {
         version = "custom";
 
@@ -39,6 +39,27 @@ let
           rev = "address-rdma-gpu-locks";
           hash = "sha256-GosFIWxIB48Egb1MqJrR3xhsUsQeWdRk5rV93USY6wQ=";
         };
+
+        # mlx.meta.changelog fails to evaluate as it depends on mlx.src.tag which is not defined in
+        # this override
+        meta = old.meta // {
+          changelog = "";
+        };
+      });
+
+      # https://github.com/exo-explore/exo/blob/v1.0.69/pyproject.toml#L64
+      mlx-lm = prev.mlx-lm.overridePythonAttrs (old: {
+        version = "custom";
+
+        src = fetchFromGitHub {
+          owner = "rltakashige";
+          repo = "mlx-lm";
+          rev = "leo/fix-deepseek-v32-indexer";
+          hash = "sha256-sRMykX0hd15VF8tdO5MCjuVxkQvpjeluaS8U+wQvP4Q=";
+        };
+
+        # mlx-lm.meta.changelog fails to evaluate as it depends on mlx-lm.src.tag which is not
+        # defined in this override
         meta = old.meta // {
           changelog = "";
         };
@@ -56,7 +77,7 @@ let
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname src version;
-      hash = "sha256-Ga3/Yhg2Wn2w8cnNtq11/AN7K4nht4chSEIVOkYEI/U=";
+      hash = "sha256-gwOdA2sHz8n4GfNjK+OYmttXUTle4WYmAE2Y0KXYrwg=";
     };
 
     # Bypass rust nightly features not being available on rust stable
@@ -200,6 +221,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # Require internet access:
     # openai_harmony.HarmonyError: error downloading or loading vocab file: failed to download or load vocab file
+    "TestParseGptOssMaxTokensTruncation"
     "test_both_formats_produce_identical_tool_calls"
     "test_format_a_yields_tool_call"
     "test_format_b_yields_tool_call"
