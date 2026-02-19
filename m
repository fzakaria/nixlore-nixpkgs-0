From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] vscode-extensions.mkhl.direnv: set the default value of executable config
Date: Thu, 19 Feb 2026 22:54:00 +0000
Message-ID: <492288.patch.9039cc9622bd@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/9039cc9622bd17bdb3d209827abaa66d8831e0cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 15 +---------
 .../vscode/extensions/mkhl.direnv/default.nix | 30 +++++++++++++++++++
 2 files changed, 31 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index cd13ad2fa55d..8cfee23f25b2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3070,20 +3070,7 @@ let
         };
       };
 
-      mkhl.direnv = buildVscodeMarketplaceExtension {
-        mktplcRef = {
-          publisher = "mkhl";
-          name = "direnv";
-          version = "0.17.0";
-          hash = "sha256-9sFcfTMeLBGw2ET1snqQ6Uk//D/vcD9AVsZfnUNrWNg=";
-        };
-        meta = {
-          description = "direnv support for Visual Studio Code";
-          license = lib.licenses.bsd0;
-          downloadPage = "https://marketplace.visualstudio.com/items?itemName=mkhl.direnv";
-          maintainers = [ ];
-        };
-      };
+      mkhl.direnv = callPackage ./mkhl.direnv { };
 
       mkhl.shfmt = callPackage ./mkhl.shfmt { };
 
diff --git a/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix b/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix
new file mode 100644
index 000000000000..1eb24cbe4ae7
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/mkhl.direnv/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  vscode-utils,
+  jq,
+  moreutils,
+  direnv,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    publisher = "mkhl";
+    name = "direnv";
+    version = "0.17.0";
+    hash = "sha256-9sFcfTMeLBGw2ET1snqQ6Uk//D/vcD9AVsZfnUNrWNg=";
+  };
+  nativeBuildInputs = [
+    jq
+    moreutils
+  ];
+  postInstall = ''
+    cd "$out/$installPrefix"
+    jq -e '.contributes.configuration.properties."direnv.path.executable".default = "${lib.getExe direnv}"' package.json | sponge package.json
+  '';
+  meta = {
+    description = "direnv support for Visual Studio Code";
+    license = lib.licenses.bsd0;
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=mkhl.direnv";
+    maintainers = [ ];
+  };
+}
