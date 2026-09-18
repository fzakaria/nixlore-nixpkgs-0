From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.posit.air-vscode: init at 0.28.0
Date: Fri, 18 Sep 2026 13:01:46 +0000
Message-ID: <564586.patch.7f03a04913ee@nixpkgs.nixlore.dev>
In-Reply-To: <564586@nixpkgs.nixlore.dev>
References: <564586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564586/commits/7f03a04913eed7cc1fec4be830fc1f783839e005
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../extensions/posit.air-vscode/default.nix   | 27 +++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9f0f2fe0a8aa..91534a91b0e5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3867,6 +3867,8 @@ let
         };
       };
 
+      posit.air-vscode = callPackage ./posit.air-vscode { };
+
       prettier.prettier-vscode = callPackage ./prettier.prettier-vscode { };
 
       prince781.vala = callPackage ./prince781.vala { };
diff --git a/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
new file mode 100644
index 000000000000..97e1f8b6b0e8
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/posit.air-vscode/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  vscode-utils,
+  air-formatter,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "air-vscode";
+    publisher = "posit";
+    version = "0.28.0";
+    hash = "sha256-/B5Qzbndk4l+PyEWlODfIOkBPSVrh6Qi3gFrNmUjykE=";
+  };
+  patchPhase = ''
+    runHook prePatch
+    rm bundled/bin/air
+    ln -s "${lib.getExe air-formatter}" bundled/bin/air
+    runHook postPatch
+  '';
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/Posit.air-vscode/changelog";
+    description = "A Visual Studio Code extension for Air, an R formatter and language server, written in Rust.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Posit.air-vscode";
+    homepage = "https://posit-dev.github.io/air";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.chvp ];
+  };
+}
