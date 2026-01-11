From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.nomicfoundation.hardhat-solidity: init at 0.8.26
Date: Sun, 11 Jan 2026 04:18:30 +0000
Message-ID: <478920.patch.9193a7372c58@nixpkgs.nixlore.dev>
In-Reply-To: <478920@nixpkgs.nixlore.dev>
References: <478920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478920/commits/9193a7372c5803cc1574e912c6f7ed296e230a88
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../default.nix                               | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/nomicfoundation.hardhat-solidity/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8e270b905249..07793caaea5f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3600,6 +3600,8 @@ let
         };
       };
 
+      nomicfoundation.hardhat-solidity = callPackage ./nomicfoundation.hardhat-solidity { };
+
       nonylene.dark-molokai-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "dark-molokai-theme";
diff --git a/pkgs/applications/editors/vscode/extensions/nomicfoundation.hardhat-solidity/default.nix b/pkgs/applications/editors/vscode/extensions/nomicfoundation.hardhat-solidity/default.nix
new file mode 100644
index 000000000000..8437955ff8c8
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/nomicfoundation.hardhat-solidity/default.nix
@@ -0,0 +1,19 @@
+{ lib, vscode-utils }:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "hardhat-solidity";
+    publisher = "nomicfoundation";
+    version = "0.8.26";
+    hash = "sha256-AXiGdUjoFl0R41bRJeGc1Gqs/O6foDwqiH2MmkKxhdo=";
+  };
+
+  meta = {
+    changelog = "https://github.com/NomicFoundation/hardhat-vscode/blob/main/client/CHANGELOG.md";
+    description = "Solidity and Hardhat support for Visual Studio Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=nomicfoundation.hardhat-solidity";
+    homepage = "https://github.com/NomicFoundation/hardhat-vscode";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.iamanaws ];
+  };
+}
