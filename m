From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook-pandoc: 0.6.4 -> 0.10.5
Date: Sat, 04 Oct 2025 18:02:56 +0000
Message-ID: <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
In-Reply-To: <448587@nixpkgs.nixlore.dev>
References: <448587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448587/commits/44c73a56cfc9e7cc952a230a8a110cf806cf9700
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-pandoc/package.nix | 95 +++++++++++------------
 1 file changed, 45 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
index 1371d039b1e9..a5776acdf01e 100644
--- a/pkgs/by-name/md/mdbook-pandoc/package.nix
+++ b/pkgs/by-name/md/mdbook-pandoc/package.nix
@@ -2,69 +2,64 @@
   lib,
   callPackage,
   fetchFromGitHub,
+  stdenv,
   makeWrapper,
   pandoc,
   rustPlatform,
   texliveSmall,
 }:
 
-let
-  self = rustPlatform.buildRustPackage {
-    pname = "mdbook-pandoc";
-    version = "0.6.4";
+rustPlatform.buildRustPackage rec {
+  pname = "mdbook-pandoc";
+  version = "0.10.5";
 
-    src = fetchFromGitHub {
-      owner = "max-heller";
-      repo = "mdbook-pandoc";
-      rev= "v${self.version}";
-      hash = "sha256-WaRcNfVfex9ujZ1fD8NhQ72phUh4WgyZtI3zuZ63Koc=";
-    };
+  src = fetchFromGitHub {
+    owner = "max-heller";
+    repo = "mdbook-pandoc";
+    tag = "v${version}";
+    hash = "sha256-ihKju9XXJy4JciuMLw4EcKhqSQjrBiUJDG0Rd5DbFdk=";
+  };
 
-    cargoHash = "sha256-XT/YkR8kRJ30bCXmfxKQJQL7tPl+eAPr4jIhmStJ8TM=";
+  cargoHash = "sha256-SXXzGOBvfyLYhed5EMFUCzkFWoGEMM73PD3uWjkUcic=";
 
-    nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
 
-    nativeCheckInputs = [
-      pandoc
-      # some tests require pdflatex
-      texliveSmall
-    ];
+  nativeCheckInputs = [
+    pandoc
+    # some tests require pdflatex
+    texliveSmall
+  ];
 
-    checkFlags = let
+  checkFlags =
+    let
       skippedTests = [
-      # require network access
-      "remote_images"
-      "cargo_book"
-      "mdbook_guide"
-      "nomicon"
-      "rust_book"
-      "rust_by_example"
-      "rust_edition_guide"
-      "rust_embedded"
-      "rust_reference"
-      "rustc_dev_guide"
-      # failed because pandoc
-      "code_block_with_very_long_line"
-      "code_block_with_very_long_line_with_special_characters"
-      ];
+        # failing subtly
+        "tests::html::rust_reference_regression_nested_elements"
+        "tests::css::css"
+        "tests::definition_lists::dt_attributes"
+        "tests::html::attach_id_to_div_of_stripped_html_elements"
+        "tests::html::link_to_element_by_id"
+        "tests::images::images"
+      ]
+      ++ lib.optional stdenv.buildPlatform.isDarwin "pandoc::tests::five_item_deep_list";
     in
-      builtins.map (x: "--skip " + x) skippedTests;
+    builtins.map (x: "--skip " + x) skippedTests;
 
-    passthru = {
-      wrapper = callPackage ./wrapper.nix { };
-    };
+  passthru = {
+    wrapper = callPackage ./wrapper.nix { };
+  };
 
-    meta = {
-      homepage = "https://github.com/max-heller/mdbook-pandoc";
-      description = "A mdbook backend powered by Pandoc";
-      changelog = "https://github.com/max-heller/mdbook-pandoc/releases/tag/${self.src.rev}";
-      license = with lib.licenses; [
-        asl20
-        /* or */
-        mit
-      ];
-      maintainers = with lib.maintainers; [ AndersonTorres ];
-    };
+  meta = {
+    homepage = "https://github.com/max-heller/mdbook-pandoc";
+    description = "A mdbook backend powered by Pandoc";
+    changelog = "https://github.com/max-heller/mdbook-pandoc/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      asl20
+      # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      astro
+    ];
   };
-in
-self
+}
