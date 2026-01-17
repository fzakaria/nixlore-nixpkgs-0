From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-ai: fix gcc15 build
Date: Sat, 17 Jan 2026 11:30:35 +0000
Message-ID: <480994.patch.9a54ea5da311@nixpkgs.nixlore.dev>
In-Reply-To: <480994@nixpkgs.nixlore.dev>
References: <480994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480994/commits/9a54ea5da311b4cd61ea94030e122aa1e002f2d1
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-ai/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
index bf701de5f5fa..f6027464ee93 100644
--- a/pkgs/by-name/ls/lsp-ai/package.nix
+++ b/pkgs/by-name/ls/lsp-ai/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   cmake,
+  oniguruma,
   openssl,
   zlib,
   perl,
@@ -56,10 +57,14 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
     zlib
   ];
 
+  # use system oniguruma since the bundled one fails to build with gcc15
+  env.RUSTONIG_SYSTEM_LIBONIG = 1;
+
   cargoBuildFlags = [ "-p lsp-ai" ];
 
   passthru.updateScript = gitUpdater {
