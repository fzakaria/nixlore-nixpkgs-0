From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrefly: build against system jemalloc
Date: Thu, 09 Oct 2025 15:06:36 +0000
Message-ID: <450335.patch.ac0757e6932d@nixpkgs.nixlore.dev>
In-Reply-To: <450335@nixpkgs.nixlore.dev>
References: <450335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450335/commits/ac0757e6932df06ccb20ff17d6b310d7f1518235
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/450180
Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/py/pyrefly/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index fc2c6d6110a4..f4e731a685f0 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  rust-jemalloc-sys,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pyrefly";
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildAndTestSubdir = "pyrefly";
   cargoHash = "sha256-46kcoBG/PWwf8VdlvLNzEhfYRTmmKi/uTjwFkl7Wozg=";
 
+  buildInputs = [ rust-jemalloc-sys ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
