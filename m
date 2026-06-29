From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.prateekmahendrakar.prettyxml: init 6.8.0
Date: Mon, 29 Jun 2026 14:48:44 +0000
Message-ID: <536690.patch.f127a637f447@nixpkgs.nixlore.dev>
In-Reply-To: <536690@nixpkgs.nixlore.dev>
References: <536690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536690/commits/f127a637f4478bfa8ec4c062f6bee2659df6f654
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 ++
 .../prateekmahendrakar.prettyxml/default.nix  | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4ec3a230386a..0eb23dcf58a0 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3840,6 +3840,8 @@ let
         };
       };
 
+      prateekmahendrakar.prettyxml = callPackage ./prateekmahendrakar.prettyxml { };
+
       pylyzer.pylyzer = callPackage ./pylyzer.pylyzer { };
 
       pythagoratechnologies.gpt-pilot-vs-code = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix b/pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix
new file mode 100644
index 000000000000..fca03b0b333c
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "prettyxml";
+    publisher = "prateekmahendrakar";
+    version = "6.8.0";
+    hash = "sha256-QfFrWxuHPVmIHgTEdiWPG7J5j3G/Fw1mvV8RY27VpQk=";
+  };
+  meta = {
+    description = "Formats XML documents just like Visual Studio.";
+    homepage = "https://github.com/pmahend1/prettyxml#readme";
+    changelog = "https://github.com/pmahend1/prettyxml/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=prateekmahendrakar.prettyxml";
+    license = lib.licenses.mit;
+  };
+}
