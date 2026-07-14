From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.anthropic.claude-code: remove x86_64-darwin
Date: Tue, 14 Jul 2026 06:23:54 +0000
Message-ID: <541709.patch.1f20df8a20c5@nixpkgs.nixlore.dev>
In-Reply-To: <541709@nixpkgs.nixlore.dev>
References: <541709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541709/commits/1f20df8a20c5172d0ef19918fd3be75318da86f1
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs 26.11 has dropped support for x86_64-darwin, so the platform can
no longer be evaluated. This also broke the update script, which iterates
over the supported platforms to refresh the per-arch vsix hashes and
aborted on x86_64-darwin.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../vscode/extensions/anthropic.claude-code/default.nix      | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index f547aec1465c..e29ed08e55e1 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -27,10 +27,6 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
           arch = "linux-arm64";
           hash = "sha256-lgE5dld8lvt/dyGVNjR1ZiV2qtBu9pMZayNe5dBfHo0=";
         };
-        "x86_64-darwin" = {
-          arch = "darwin-x64";
-          hash = "sha256-AnqO7aZ3uybYnAHYCi5ppZ/5xOuiTqs+75TflN7bVow=";
-        };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
           hash = "sha256-KKuUXjfIsngnKrSLTMYNzb6XVZkJszUwIihCGHQJ0gU=";
@@ -60,7 +56,6 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
-      "x86_64-darwin"
       "aarch64-darwin"
     ];
   };
