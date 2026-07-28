From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] panache: add update script
Date: Tue, 28 Jul 2026 23:02:11 +0000
Message-ID: <546861.patch.7fb6f9662aa5@nixpkgs.nixlore.dev>
In-Reply-To: <546861@nixpkgs.nixlore.dev>
References: <546861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546861/commits/7fb6f9662aa5226e051b33c38f7ad244206ab4f7
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panache/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/panache/package.nix b/pkgs/by-name/pa/panache/package.nix
index 1a8079e31d46..75633f5c11b4 100644
--- a/pkgs/by-name/pa/panache/package.nix
+++ b/pkgs/by-name/pa/panache/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -36,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage target/man/*
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Language server, formatter, and linter for Pandoc, Quarto, and R Markdown";
     homepage = "https://github.com/jolars/panache";
