From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-ai: enable structuredAttrs
Date: Mon, 02 Nov 2026 15:54:02 +0000
Message-ID: <582291.patch.57573b1762ef@nixpkgs.nixlore.dev>
In-Reply-To: <582291@nixpkgs.nixlore.dev>
References: <582291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582291/commits/57573b1762ef175bfbe0185dde03ffdbaf139982
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-ai/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
index 85ab9766bfb9..eceda32d67b0 100644
--- a/pkgs/by-name/ls/lsp-ai/package.nix
+++ b/pkgs/by-name/ls/lsp-ai/package.nix
@@ -14,6 +14,9 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lsp-ai";
   version = "0.7.1";
+
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "SilasMarvin";
     repo = "lsp-ai";
@@ -65,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # use system oniguruma since the bundled one fails to build with gcc15
   env.RUSTONIG_SYSTEM_LIBONIG = 1;
 
-  cargoBuildFlags = [ "-p lsp-ai" ];
+  cargoBuildFlags = [ "--package=lsp-ai" ];
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
