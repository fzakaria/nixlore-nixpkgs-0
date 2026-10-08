From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rdebugger.r-debugger: init at 0.5.6
Date: Thu, 08 Oct 2026 13:08:44 +0000
Message-ID: <571721.patch.9223e96e9551@nixpkgs.nixlore.dev>
In-Reply-To: <571721@nixpkgs.nixlore.dev>
References: <571721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571721/commits/9223e96e9551026e546d05a1536be84a76abb4bb
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix      | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 288e3ed8612f..b67fa9dc4268 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3953,6 +3953,24 @@ let
 
       rangav.vscode-thunder-client = callPackage ./rangav.vscode-thunder-client { };
 
+      rdebugger.r-debugger = buildVscodeMarketplaceExtension (finalAttrs: {
+        mktplcRef = {
+          name = "r-debugger";
+          publisher = "RDebugger";
+          version = "0.5.6";
+          hash = "sha256-Ru3XzmZb6l/b3b4fWC3V++QXqSqrjuPnqvfkC/qL2oA=";
+        };
+
+        meta = {
+          description = "R Debugger Extension for Visual Studio Code";
+          changelog = "https://github.com/ManuelHentschel/VSCode-R-Debugger/releases/tag/v${finalAttrs.version}";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=RDebugger.r-debugger";
+          homepage = "https://github.com/ManuelHentschel/VSCode-R-Debugger";
+          license = lib.licenses.mit;
+          maintainers = [ lib.maintainers.chvp ];
+        };
+      });
+
       rebornix.ruby = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "ruby";
