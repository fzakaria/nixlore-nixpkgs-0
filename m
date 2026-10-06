From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailspin: install shell completions and man page
Date: Tue, 06 Oct 2026 05:26:21 +0000
Message-ID: <570770.patch.f263416e4bcf@nixpkgs.nixlore.dev>
In-Reply-To: <570770@nixpkgs.nixlore.dev>
References: <570770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570770/commits/f263416e4bcf52b983d8ea4fc57eeb531845a251
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ta/tailspin/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
index 9e4f32b1cedb..df4bee0faadd 100644
--- a/pkgs/by-name/ta/tailspin/package.nix
+++ b/pkgs/by-name/ta/tailspin/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   stdenv,
   versionCheckHook,
   nix-update-script,
@@ -20,11 +21,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-C3OORW5aeDrRDTlfvRNW3RLE0p8wFs1qbIKl/XpzThs=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postPatch = ''
     substituteInPlace tests/utils.rs --replace-fail \
       'target/debug' "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$cargoCheckType"
   '';
 
+  postInstall = ''
+    installShellCompletion completions/tspin.{bash,fish,zsh}
+    installManPage man/tspin.1
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/tspin";
   doInstallCheck = true;
