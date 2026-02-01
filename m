From: "Heno Pied" <13500516+henopied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-pandoc: 0.10.5 -> 0.11.0
Date: Sun, 01 Feb 2026 08:42:29 +0000
Message-ID: <485869.patch.14ca6d303cef@nixpkgs.nixlore.dev>
In-Reply-To: <485869@nixpkgs.nixlore.dev>
References: <485869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485869/commits/14ca6d303ceffe3cdacc045a0ba93f935eb408c2
X-GitHub-Login: henopied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades to mdbook v0.5. https://github.com/max-heller/mdbook-pandoc/releases/tag/v0.11.0

Also, tests seem to be passing, so they are reenabled.
---
 pkgs/by-name/md/mdbook-pandoc/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
index 51d25f543b6d..c485436d90f8 100644
--- a/pkgs/by-name/md/mdbook-pandoc/package.nix
+++ b/pkgs/by-name/md/mdbook-pandoc/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-pandoc";
-  version = "0.10.5";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "max-heller";
     repo = "mdbook-pandoc";
     tag = "v${version}";
-    hash = "sha256-ihKju9XXJy4JciuMLw4EcKhqSQjrBiUJDG0Rd5DbFdk=";
+    hash = "sha256-lLuw6CZPWHZ8DZz/lWTd+eEv688HcbkvsxLRvW38RKs=";
   };
 
-  cargoHash = "sha256-SXXzGOBvfyLYhed5EMFUCzkFWoGEMM73PD3uWjkUcic=";
+  cargoHash = "sha256-TMFnF/aTJ2UrtnPZ4UOQke6dtUZbUxywf4JIX53mhKY=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -30,21 +30,6 @@ rustPlatform.buildRustPackage rec {
     texliveSmall
   ];
 
-  checkFlags =
-    let
-      skippedTests = [
-        # failing subtly
-        "tests::html::rust_reference_regression_nested_elements"
-        "tests::css::css"
-        "tests::definition_lists::dt_attributes"
-        "tests::html::attach_id_to_div_of_stripped_html_elements"
-        "tests::html::link_to_element_by_id"
-        "tests::images::images"
-      ]
-      ++ lib.optional stdenv.buildPlatform.isDarwin "pandoc::tests::five_item_deep_list";
-    in
-    builtins.map (x: "--skip=" + x) skippedTests;
-
   passthru = {
     wrapper = callPackage ./wrapper.nix { };
   };
