From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] languagetool-rust: 2.1.5 -> 3.0.0
Date: Sun, 26 Oct 2025 16:13:52 +0000
Message-ID: <455921.patch.25556b8b9b3a@nixpkgs.nixlore.dev>
In-Reply-To: <455921@nixpkgs.nixlore.dev>
References: <455921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455921/commits/25556b8b9b3a5376d61a7c14bb60a92e029248fe
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jeertmans/languagetool-rust/releases/tag/v3.0.0
---
 pkgs/by-name/la/languagetool-rust/package.nix | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/la/languagetool-rust/package.nix b/pkgs/by-name/la/languagetool-rust/package.nix
index c90d9800baf7..55764d9e6739 100644
--- a/pkgs/by-name/la/languagetool-rust/package.nix
+++ b/pkgs/by-name/la/languagetool-rust/package.nix
@@ -6,20 +6,21 @@
   installShellFiles,
   pkg-config,
   openssl,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "languagetool-rust";
-  version = "2.1.5";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "jeertmans";
     repo = "languagetool-rust";
     rev = "v${version}";
-    hash = "sha256-8YgSxAF4DA1r7ylj6rx+fGubvT7MeiRQeowuiu0GWwQ=";
+    hash = "sha256-LHlM+PJbBqsgOwK9Mw8oVVP+dq4IBFhxjRaXLIGxZPg=";
   };
 
-  cargoHash = "sha256-MIGoGEd/N2qlcawYRLMuac4SexHEMJnOS+FbPFJIsso=";
+  cargoHash = "sha256-VfvdIjNIHpvN370/3y2XXxaIyEL9+tG0OcnONhs9Z2I=";
 
   buildFeatures = [ "full" ];
 
@@ -31,6 +32,9 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     # requires network access
+    "--skip=api::server::tests::test_server_annotate"
+    "--skip=api::server::tests::test_server_check_multiple_and_join"
+    "--skip=api::server::tests::test_server_check_multiple_and_join_without_context"
     "--skip=server::tests::test_server_check_data"
     "--skip=server::tests::test_server_check_text"
     "--skip=server::tests::test_server_languages"
@@ -39,12 +43,15 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_match_positions_2"
     "--skip=test_match_positions_3"
     "--skip=test_match_positions_4"
-    "--skip=src/lib/lib.rs"
+    "--skip=src/lib.rs"
     "--skip=test_basic_check_data"
     "--skip=test_basic_check_file"
     "--skip=test_basic_check_files"
+    "--skip=test_basic_check_no_errors"
+    "--skip=test_basic_check_ping"
     "--skip=test_basic_check_piped"
     "--skip=test_basic_check_text"
+    "--skip=test_basic_check_stdin_verbose"
     "--skip=test_check_with_dict"
     "--skip=test_check_with_dicts"
     "--skip=test_check_with_disabled_categories"
@@ -78,11 +85,13 @@ rustPlatform.buildRustPackage rec {
       --zsh <($out/bin/ltrs completions zsh)
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "LanguageTool API in Rust";
     homepage = "https://github.com/jeertmans/languagetool-rust";
-    license = licenses.mit;
-    maintainers = with maintainers; [ name-snrl ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ name-snrl ];
     mainProgram = "ltrs";
   };
 }
