From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.astro-build.astro-vscode: add platform-specific sources
Date: Sun, 15 Nov 2026 20:28:34 +0000
Message-ID: <588736.patch.29292d353c4b@nixpkgs.nixlore.dev>
In-Reply-To: <588736@nixpkgs.nixlore.dev>
References: <588736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588736/commits/29292d353c4bd3f02ab3ae9a1c49a66eaa8091c0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../astro-build.astro-vscode/default.nix      | 41 +++++++++++++++++++
 .../editors/vscode/extensions/default.nix     | 17 +-------
 2 files changed, 42 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
new file mode 100644
index 000000000000..a682db0ec3d9
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/astro-build.astro-vscode/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  vscode-utils,
+}:
+
+let
+  sources = {
+    x86_64-linux = {
+      arch = "linux-x64";
+      hash = "sha256-FoSeTMDSSvkP7uh4nXTjWdAgIhZjuQ9AtzYjQOPJH7Q=";
+    };
+    aarch64-linux = {
+      arch = "linux-arm64";
+      hash = "sha256-JRGWsYoJAzACJDcd/RwpP1F9BAs/DJqcsi1rrLNkO4Y=";
+    };
+    aarch64-darwin = {
+      arch = "darwin-arm64";
+      hash = "sha256-RH9u3fi755jhpQHRF90iYJZGEtG0IGKNp0TsJx+6tGQ=";
+    };
+  };
+  base =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
+in
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = base // {
+    name = "astro-vscode";
+    publisher = "astro-build";
+    version = "2.17.4";
+  };
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/astro-build.astro-vscode/changelog";
+    description = "Astro language support for VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=astro-build.astro-vscode";
+    homepage = "https://github.com/withastro/language-tools";
+    license = lib.licenses.mit;
+    platforms = lib.attrNames sources;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 288e3ed8612f..2df8a5a793ba 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -410,22 +410,7 @@ let
 
       astral-sh.ty = callPackage ./astral-sh.ty { };
 
-      astro-build.astro-vscode = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          name = "astro-vscode";
-          publisher = "astro-build";
-          version = "2.17.4";
-          hash = "sha256-JRGWsYoJAzACJDcd/RwpP1F9BAs/DJqcsi1rrLNkO4Y=";
-        };
-        meta = {
-          changelog = "https://marketplace.visualstudio.com/items/astro-build.astro-vscode/changelog";
-          description = "Astro language support for VS Code";
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=astro-build.astro-vscode";
-          homepage = "https://github.com/withastro/language-tools";
-          license = lib.licenses.mit;
-          maintainers = [ ];
-        };
-      };
+      astro-build.astro-vscode = callPackage ./astro-build.astro-vscode { };
 
       asvetliakov.vscode-neovim = buildVscodeMarketplaceExtension {
         mktplcRef = {
