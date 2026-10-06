From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manix: install shell completions and man page
Date: Tue, 06 Oct 2026 05:17:57 +0000
Message-ID: <570758.patch.76db28572128@nixpkgs.nixlore.dev>
In-Reply-To: <570758@nixpkgs.nixlore.dev>
References: <570758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570758/commits/76db285721281028708b764b56f0808e44e75100
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ma/manix/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ma/manix/package.nix b/pkgs/by-name/ma/manix/package.nix
index c74f084fa324..5fe254f31f0f 100644
--- a/pkgs/by-name/ma/manix/package.nix
+++ b/pkgs/by-name/ma/manix/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-FTrKdOuXTOqr7on4RzYl/UxgUJqh+Rk3KJXqsW0fuo0=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  # --generate and --print-man still require the positional QUERY argument
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd manix \
+      --bash <($out/bin/manix --generate bash "") \
+      --fish <($out/bin/manix --generate fish "") \
+      --zsh <($out/bin/manix --generate zsh "")
+    $out/bin/manix --print-man "" > manix.1
+    installManPage manix.1
+  '';
+
   meta = {
     description = "Fast CLI documentation searcher for Nix";
     homepage = "https://github.com/nix-community/manix";
