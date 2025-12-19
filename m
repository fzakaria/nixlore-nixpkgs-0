From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] mdcat: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:55:01 +0000
Message-ID: <472429.patch.94bdf7ab1d26@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/94bdf7ab1d2657fc8769f4c2b23c5664653b29b6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdcat/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
index 90211ef1b393..613abfc30bde 100644
--- a/pkgs/tools/text/mdcat/default.nix
+++ b/pkgs/tools/text/mdcat/default.nix
@@ -41,14 +41,14 @@ rustPlatform.buildRustPackage rec {
   nativeCheckInputs = [ ansi2html ];
   # Skip tests that use the network and that include files.
   checkFlags = [
-    "--skip magic::tests::detect_mimetype_of_larger_than_magic_param_bytes_max_length"
-    "--skip magic::tests::detect_mimetype_of_magic_param_bytes_max_length"
-    "--skip magic::tests::detect_mimetype_of_png_image"
-    "--skip magic::tests::detect_mimetype_of_svg_image"
-    "--skip resources::tests::read_url_with_http_url_fails_when_size_limit_is_exceeded"
-    "--skip resources::tests::read_url_with_http_url_fails_when_status_404"
-    "--skip resources::tests::read_url_with_http_url_returns_content_when_status_200"
-    "--skip iterm2_tests_render_md_samples_images_md"
+    "--skip=magic::tests::detect_mimetype_of_larger_than_magic_param_bytes_max_length"
+    "--skip=magic::tests::detect_mimetype_of_magic_param_bytes_max_length"
+    "--skip=magic::tests::detect_mimetype_of_png_image"
+    "--skip=magic::tests::detect_mimetype_of_svg_image"
+    "--skip=resources::tests::read_url_with_http_url_fails_when_size_limit_is_exceeded"
+    "--skip=resources::tests::read_url_with_http_url_fails_when_status_404"
+    "--skip=resources::tests::read_url_with_http_url_returns_content_when_status_200"
+    "--skip=iterm2_tests_render_md_samples_images_md"
   ];
 
   postInstall = ''
