From: "Josh Asplund" <joshasplund@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mise: 2026.11.6 -> 2026.12.2
Date: Thu, 03 Dec 2026 16:25:51 +0000
Message-ID: <597104.patch.0fa9eb2dc19d@nixpkgs.nixlore.dev>
In-Reply-To: <597104@nixpkgs.nixlore.dev>
References: <597104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597104/commits/0fa9eb2dc19d138adbdd9f7714db2fe6ef5df5da
X-GitHub-Login: joshuata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds skipped test that breaks under nix
---
 pkgs/by-name/mi/mise/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 22e62f822a80..93d6e7b0dc41 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.11.6";
+  version = "2026.12.2";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3F3KGCq2HeNRJVGPG9juojmhrPObZM6l0r6lIa54hXg=";
+    hash = "sha256-p3X7UW/d4jzUqgce7XdpAU6GCRr/18uujXYFqkkJ+Ng=";
   };
 
-  cargoHash = "sha256-nN/TdmKrNtQIyVhRzKlYPBEh8yGB1+CZli2fjlO/OTo=";
+  cargoHash = "sha256-2KtJQ5Jwt+zVUZuMcaljDJuKPApiOlTpyftCDRJ7HWE=";
 
   nativeBuildInputs = [
     cmake
@@ -165,6 +165,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # runs the completer with PATH=/usr/bin:/bin, which needs awk
     "--skip"
     "cli::completion::shell_name_tests::a_run_completer_does_not_evaluate_the_words_it_is_given"
+    # sandbox writes config that gets interpreted as another registry
+    "--skip"
+    "backend::cargo::native_binstall::tests::cargo_registry_config_sends_the_install_to_cargo"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # shell out to macOS system binaries that the darwin sandbox refuses to exec
