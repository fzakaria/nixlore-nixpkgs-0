From: "Jonas Eana" <jonas@eana.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-mcp-server: 1.0.0 -> 1.0.0-unstable-2026-06-09, pnpm_8 -> pnpm_10
Date: Fri, 03 Jul 2026 10:56:52 +0000
Message-ID: <538087.patch.45d0a72ba723@nixpkgs.nixlore.dev>
In-Reply-To: <538087@nixpkgs.nixlore.dev>
References: <538087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538087/commits/45d0a72ba723e2bb2c826da78ca8fc1b964067f5
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opentofu-mcp-server/package.nix        | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
index 0c7412035ff9..3d1b3463daeb 100644
--- a/pkgs/by-name/op/opentofu-mcp-server/package.nix
+++ b/pkgs/by-name/op/opentofu-mcp-server/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   nodejs,
-  nix-update-script,
-  pnpm_8,
+  pnpm_10,
   pnpmConfigHook,
   makeWrapper,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentofu-mcp-server";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2026-06-09";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,20 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "opentofu";
     repo = "opentofu-mcp-server";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-qgjAnoduzAjvxgbgG8QW53CMF3/bW0NQhDbVv3ebntw=";
+    rev = "59ee379fff12389a25e75dc26768f8602e505a91";
+    hash = "sha256-pPeqlJ/M7ylD7bniVbw/HqsFkZywHISmzpqsQG0VhoU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 3;
-    pnpm = pnpm_8;
-    hash = "sha256-8U+yGjUtgpASLU5LewUMRFT0uxz45trw27+HH/h+sdA=";
+    fetcherVersion = 4;
+    pnpm = pnpm_10;
+    hash = "sha256-N9+sbSsae1wOmHkOQ1+Km97w7T+BLuZKdskWZs8c4kw=";
   };
 
   nativeBuildInputs = [
     nodejs
-    pnpm_8
+    pnpm_10
     pnpmConfigHook
     makeWrapper
   ];
@@ -54,12 +54,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
 
   meta = {
     description = "OpenTofu MCP server for accessing the OpenTofu Registry";
     homepage = "https://github.com/opentofu/opentofu-mcp-server";
-    changelog = "https://github.com/opentofu/opentofu-mcp-server/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/opentofu/opentofu-mcp-server/commits/main";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ eana ];
     mainProgram = "opentofu-mcp-server";
