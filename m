From: "Daniel Unverricht" <daniel@unverricht.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vscode-extensions.ms-python.vscode-python-envs: reference to GitHub changelog
Date: Tue, 02 Jun 2026 09:12:55 +0000
Message-ID: <527062.patch.0b28b20a4196@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062/commits/0b28b20a4196f731baa2412149b5688c56e12bc5
X-GitHub-Login: dunv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point meta.changelog at the upstream GitHub releases page instead of
the marketplace URL, which returns 404 for this extension. The build
is converted to the finalAttrs form so the changelog can reference the
package version.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../extensions/ms-python.vscode-python-envs/default.nix      | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
index 63567978a2f9..cdcf8df2bba4 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
@@ -4,7 +4,7 @@
   vscode-utils,
 }:
 
-vscode-utils.buildVscodeMarketplaceExtension {
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   mktplcRef =
     let
       sources = {
@@ -38,6 +38,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     description = "Provides a unified python environment experience";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.vscode-python-envs";
     homepage = "https://github.com/microsoft/vscode-python-environments";
+    changelog = "https://github.com/microsoft/vscode-python-environments/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       Zocker1999NET
@@ -49,4 +50,4 @@ vscode-utils.buildVscodeMarketplaceExtension {
       "aarch64-darwin"
     ];
   };
-}
+})
