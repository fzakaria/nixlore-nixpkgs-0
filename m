From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.inferrinizzard.prettier-sql-vscode: init at 1.6.0
Date: Fri, 10 Jul 2026 17:26:12 +0000
Message-ID: <540448.patch.58516652a821@nixpkgs.nixlore.dev>
In-Reply-To: <540448@nixpkgs.nixlore.dev>
References: <540448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540448/commits/58516652a82146794309d6d5abf597095d598d3f
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../default.nix                               | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/inferrinizzard.prettier-sql-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 411c38472617..864d9a12268c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2359,6 +2359,8 @@ let
         };
       };
 
+      inferrinizzard.prettier-sql-vscode = callPackage ./inferrinizzard.prettier-sql-vscode { };
+
       intellsmi.comment-translate = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "intellsmi";
diff --git a/pkgs/applications/editors/vscode/extensions/inferrinizzard.prettier-sql-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/inferrinizzard.prettier-sql-vscode/default.nix
new file mode 100644
index 000000000000..c87dde51734a
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/inferrinizzard.prettier-sql-vscode/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "prettier-sql-vscode";
+    publisher = "inferrinizzard";
+    version = "1.6.0";
+    hash = "sha256-l6pf/+uv8Bn4uDMX0CbzSjydTStr73uRY550Ad9wm7Q=";
+  };
+
+  meta = {
+    description = "VSCode Extension to format SQL files";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=inferrinizzard.prettier-sql-vscode";
+    homepage = "https://github.com/sql-formatter-org/sql-formatter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AlexAntonik ];
+  };
+}
