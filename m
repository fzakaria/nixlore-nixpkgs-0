From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pastel: install shell completions and man pages
Date: Tue, 06 Oct 2026 05:17:47 +0000
Message-ID: <570755.patch.a6ed54dd042a@nixpkgs.nixlore.dev>
In-Reply-To: <570755@nixpkgs.nixlore.dev>
References: <570755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570755/commits/a6ed54dd042ab40d90da89810cde3f220806dbc7
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/pastel/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pa/pastel/package.nix b/pkgs/by-name/pa/pastel/package.nix
index 884dcb9b206d..f8f46199e1b6 100644
--- a/pkgs/by-name/pa/pastel/package.nix
+++ b/pkgs/by-name/pa/pastel/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  installShellFiles,
   rustPlatform,
 }:
 
@@ -17,6 +18,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-FPaMBxrSrmHbq5b4Q9QxElD+jAhn22gvKP55QWwZ/mo=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  env.SHELL_COMPLETIONS_DIR = "completions";
+
+  postInstall = ''
+    installShellCompletion \
+      --bash $SHELL_COMPLETIONS_DIR/pastel.bash \
+      --zsh $SHELL_COMPLETIONS_DIR/_pastel \
+      --fish $SHELL_COMPLETIONS_DIR/pastel.fish
+    installManPage $SHELL_COMPLETIONS_DIR/*.1
+  '';
+
   meta = {
     description = "Command-line tool to generate, analyze, convert and manipulate colors";
     homepage = "https://github.com/sharkdp/pastel";
