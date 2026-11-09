From: "Gofroshka" <georgiy.guse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: fix build with system libraries
Date: Mon, 09 Nov 2026 00:35:39 +0000
Message-ID: <585196.patch.2f16d1a4f7d0@nixpkgs.nixlore.dev>
In-Reply-To: <585196@nixpkgs.nixlore.dev>
References: <585196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585196/commits/2f16d1a4f7d0a86325669e8fe77b72c1ef2aac44
X-GitHub-Login: gofroshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Declare AWS-LC, Oniguruma, SQLite and zstd required by the Rust setup hook's system-library defaults. Keep the Goose version, source and Cargo hashes unchanged.

Tested CLI and desktop builds on x86_64-linux, CLI --version/--help, and goose-desktop.tests.smoke.

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 pkgs/by-name/go/goose-cli/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index cdc96b5c4a38..5e3a935311b4 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -4,12 +4,16 @@
   callPackage,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   cmake,
   dbus,
   libxcb,
+  oniguruma,
   pkg-config,
   protobuf,
   openssl,
+  sqlite,
+  zstd,
   versionCheckHook,
   nix-update-script,
   llvmPackages,
@@ -58,8 +62,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     dbus
+    oniguruma
     openssl
+    sqlite
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
 
