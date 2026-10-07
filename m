From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi-unwrapped: use system `oniguruma`
Date: Wed, 07 Oct 2026 07:43:35 +0000
Message-ID: <571211.patch.4a4818cab037@nixpkgs.nixlore.dev>
In-Reply-To: <571211@nixpkgs.nixlore.dev>
References: <571211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571211/commits/4a4818cab037b7fa025da4ecc1fc982930914bb1
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 0f2f74418061..f6f39fa9699e 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -3,7 +3,9 @@
   fetchFromGitHub,
   lib,
 
+  pkg-config,
   installShellFiles,
+  oniguruma,
   rust-jemalloc-sys,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -16,12 +18,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-V69VxhMiTY1Tgo4aW06AjwBIoXjK0Ov6oIahxk0NzGg=";
 
-  env.YAZI_GEN_COMPLETIONS = true;
-  env.VERGEN_GIT_SHA = "Nixpkgs";
-  env.VERGEN_BUILD_DATE = "2026-09-1";
+  env = {
+    YAZI_GEN_COMPLETIONS = true;
+    VERGEN_GIT_SHA = "Nixpkgs";
+    VERGEN_BUILD_DATE = "2026-09-1";
+    RUSTONIG_SYSTEM_LIBONIG = 1;
+  };
 
-  nativeBuildInputs = [ installShellFiles ];
-  buildInputs = [ rust-jemalloc-sys ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+  buildInputs = [
+    oniguruma
+    rust-jemalloc-sys
+  ];
 
   postInstall = ''
     installShellCompletion --cmd yazi \
