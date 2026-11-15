From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urx: 0.10.0 -> 0.11.0
Date: Sun, 15 Nov 2026 10:12:18 +0000
Message-ID: <588536.patch.874b6e33fe3f@nixpkgs.nixlore.dev>
In-Reply-To: <588536@nixpkgs.nixlore.dev>
References: <588536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588536/commits/874b6e33fe3f37be103d94ea5da50239c9f78f66
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hahwul/urx/blob/0.11.0/CHANGELOG.md
---
 pkgs/by-name/ur/urx/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ur/urx/package.nix b/pkgs/by-name/ur/urx/package.nix
index 43237d509c27..7e72b5c89ebd 100644
--- a/pkgs/by-name/ur/urx/package.nix
+++ b/pkgs/by-name/ur/urx/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "urx";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "hahwul";
     repo = "urx";
     tag = finalAttrs.version;
-    hash = "sha256-mGFTCKsubT+gIUxdgRAhE69WtgMghkKII/73Auffrt4=";
+    hash = "sha256-BsOcYQ2dOBXkl2eqEWyaCEsaqg/W5OGILIFb8F7DM94=";
   };
 
-  cargoHash = "sha256-PRP+iGH3fzfPOUQZAaIab7BSAUGZyxF1MX7tbfAIDks=";
+  cargoHash = "sha256-4bw6zVAe+W4jceFO1SmGPQQ5pU52MS+2oyE7cF+l5yc=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -32,6 +32,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Tests require network access
     "--skip=providers"
     "--skip=network::client::tests"
+    "--skip=notify::tests"
+    "--skip=tester_manager::tests::custom_headers_reach_the_target_but_never_the_archive"
+    "--skip=testers::archive_body::tests"
+    "--skip=testers::js_endpoint_extractor::tests"
+    "--skip=testers::link_extractor::tests"
+    "--skip=testers::spec_expander::tests"
+    "--skip=testers::status_checker::tests"
+    "--skip=output::writer::tests::test_render_produces_the_same_bytes_for_every_destination"
     "--skip=link_extractor::tests::test_client_is_built_once_and_reused"
     "--skip=link_extractor::tests::test_reused_client_extracts_from_multiple_urls"
     "--skip=status_checker::tests::test_client_is_built_once_and_reused"
@@ -41,8 +49,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  versionCheckProgramArg = [ "--version" ];
-
   meta = {
     description = "Extracts URLs from OSINT Archives for Security Insights";
     homepage = "https://github.com/hahwul/urx";
