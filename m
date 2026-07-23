From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crate2nix: modernize slightly
Date: Thu, 23 Jul 2026 00:57:03 +0000
Message-ID: <544733.patch.271416930022@nixpkgs.nixlore.dev>
In-Reply-To: <544733@nixpkgs.nixlore.dev>
References: <544733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544733/commits/2714169300222c59961856ab8e734f3bbc19b716
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cr/crate2nix/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 033c2b33e60c..170e53124ab1 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -7,16 +7,19 @@
   nix,
   nix-prefetch-git,
   installShellFiles,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "crate2nix";
   version = "0.15.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "crate2nix";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-SUuruvw1/moNzCZosHaa60QMTL+L9huWdsCBN6XZIic=";
   };
 
@@ -48,6 +51,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --bash crate2nix.bash --zsh _crate2nix --fish crate2nix.fish
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Nix build file generator for Rust crates";
     mainProgram = "crate2nix";
