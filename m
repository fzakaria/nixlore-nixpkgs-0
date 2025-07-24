From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-lsp: 1.2.5 -> 2.0.1
Date: Thu, 24 Jul 2025 12:00:34 +0000
Message-ID: <428026.patch.90eb73217a06@nixpkgs.nixlore.dev>
In-Reply-To: <428026@nixpkgs.nixlore.dev>
References: <428026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428026/commits/90eb73217a066834177cf998be2cebf8ee4b5352
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-lsp/package.nix | 25 ++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openscad-lsp/package.nix b/pkgs/by-name/op/openscad-lsp/package.nix
index 8f5b422a9897..2bdefa2e49c3 100644
--- a/pkgs/by-name/op/openscad-lsp/package.nix
+++ b/pkgs/by-name/op/openscad-lsp/package.nix
@@ -2,29 +2,38 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
+
+  # native check inputs
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openscad-lsp";
-  version = "1.2.5";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "Leathong";
     repo = "openscad-LSP";
-    rev = "dc1283df080b981f8da620744b0fb53b22f2eb84";
-    hash = "sha256-IPTBWX0kKmusijg4xAvS1Ysi9WydFaUWx/BkZbMvgJk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ACxsXGeVYmB13x/n+molCoScSOe6Zh2PYiaGGHnd4DQ=";
   };
 
-  cargoHash = "sha256-qHwtLZUM9FrzDmg9prVtSf19KtEp8cZO/7XoXtZb5IQ=";
+  cargoHash = "sha256-Q4NrRVSic7M1CFq24ffUv3d835PmaHus4Z0lLnUQ7Ts=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "--version";
 
-  # no tests exist
-  doCheck = false;
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "LSP (Language Server Protocol) server for OpenSCAD";
     mainProgram = "openscad-lsp";
     homepage = "https://github.com/Leathong/openscad-LSP";
+    changelog = "https://github.com/Leathong/openscad-LSP/releases/tag/${finalAttrs.src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ c-h-johnson ];
   };
-}
+})
