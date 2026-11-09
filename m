From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hath-rust: fix build with system libraries
Date: Mon, 09 Nov 2026 12:10:26 +0000
Message-ID: <585416.patch.045bca89cd7b@nixpkgs.nixlore.dev>
In-Reply-To: <585416@nixpkgs.nixlore.dev>
References: <585416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585416/commits/045bca89cd7ba4057c0cc600e886ac37f1c473e9
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/ha/hath-rust/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ha/hath-rust/package.nix b/pkgs/by-name/ha/hath-rust/package.nix
index 9ea67050f138..6f5f2d3a33f2 100644
--- a/pkgs/by-name/ha/hath-rust/package.nix
+++ b/pkgs/by-name/ha/hath-rust/package.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  rust-jemalloc-sys-unprefixed,
   versionCheckHook,
   nix-update-script,
 }:
@@ -19,6 +22,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gC3Ca0Db/zZtMJO08VuRLMm4EGNcs6HF++b5tlaON2g=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    rust-jemalloc-sys-unprefixed
+  ];
+
+  # The project has no tests.
+  doCheck = false;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
