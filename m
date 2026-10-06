From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difftastic: install man page
Date: Tue, 06 Oct 2026 05:18:06 +0000
Message-ID: <570761.patch.e5fcb808ebe9@nixpkgs.nixlore.dev>
In-Reply-To: <570761@nixpkgs.nixlore.dev>
References: <570761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570761/commits/e5fcb808ebe962ba77d8ba556441c4ad19342852
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/di/difftastic/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index 7c71730be5d7..f8a28b303077 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   stdenv,
   versionCheckHook,
   nix-update-script,
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-HEX8njuArbgMQI8yDr66siRB8t+4P2Q7rxHuCeaD9Uw=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [ rust-jemalloc-sys ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isStatic { RUSTFLAGS = "-C relocation-model=static"; };
@@ -28,6 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # skip flaky tests
   checkFlags = [ "--skip=options::tests::test_detect_display_width" ];
 
+  postInstall = ''
+    installManPage difft.1
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/difft";
   doInstallCheck = true;
