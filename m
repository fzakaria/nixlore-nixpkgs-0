From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leaf-markdown-viewer: add missing oniguruma to fix build
Date: Sun, 08 Nov 2026 17:13:22 +0000
Message-ID: <585010.patch.f4ff3a2c9280@nixpkgs.nixlore.dev>
In-Reply-To: <585010@nixpkgs.nixlore.dev>
References: <585010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585010/commits/f4ff3a2c9280305c3349e5a9b66132feff372d74
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: a830510299f64d60b826ae9050eaaff01d70ee60

Failed in Hydra: https://hydra.nixos.org/build/352611151
---
 pkgs/by-name/le/leaf-markdown-viewer/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leaf-markdown-viewer/package.nix b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
index f4ff36f11f6d..71fa2bfe6a1f 100644
--- a/pkgs/by-name/le/leaf-markdown-viewer/package.nix
+++ b/pkgs/by-name/le/leaf-markdown-viewer/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
   fetchFromGitHub,
+  pkg-config,
   installShellFiles,
+  oniguruma,
   nix-update-script,
   rustPlatform,
   versionCheckHook,
@@ -22,7 +24,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-OaG6LXKG2kda/Q1/jEBtetUGaX7YC8KwgI+MAd3Q9yg=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    oniguruma
+  ];
 
   # The config tests mutate the process-global LEAF_TAB_TITLE_LENGTH env var,
   # so they race against each other when cargo runs tests in parallel threads.
