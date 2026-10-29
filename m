From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.meta.pyrefly: init at 1.5.0
Date: Thu, 29 Oct 2026 10:54:22 +0000
Message-ID: <580461.patch.d733691ba7e5@nixpkgs.nixlore.dev>
In-Reply-To: <580461@nixpkgs.nixlore.dev>
References: <580461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580461/commits/d733691ba7e5747bfcf635e43d1d02fbef738635
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://marketplace.visualstudio.com/items\?itemName\=meta.pyrefly
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../extensions/meta.pyrefly/default.nix       | 49 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 288e3ed8612f..c1dfb071e3a3 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3135,6 +3135,8 @@ let
         };
       };
 
+      meta.pyrefly = callPackage ./meta.pyrefly { };
+
       mhutchie.git-graph = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "git-graph";
diff --git a/pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix b/pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix
new file mode 100644
index 000000000000..1f00fce9cb56
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/meta.pyrefly/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  vscode-utils,
+  vscode-extension-update-script,
+  pyrefly,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
+  mktplcRef =
+    let
+      sources = {
+        "x86_64-linux" = {
+          arch = "linux-x64";
+          hash = "sha256-/YQRGPQ4jOkxq8ITlocdsVkmLyDEwHjLZkj0spfbHOU=";
+        };
+        "aarch64-linux" = {
+          arch = "linux-arm64";
+          hash = "sha256-4SC8qXxTFtMPaGBOiFFRM1l7Ysjymu+g2GmAP/DEScc=";
+        };
+        "aarch64-darwin" = {
+          arch = "darwin-arm64";
+          hash = "sha256-sZLRvvkdQ3X/UQyTJGvNHHXwVgV/PVTXy5uSJ6+uzV8=";
+        };
+      };
+    in
+    {
+      publisher = "meta";
+      name = "pyrefly";
+      version = "1.5.0";
+    }
+    // sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  passthru.updateScript = vscode-extension-update-script { };
+
+  preFixup = ''
+    ln -sf ${lib.getExe pyrefly} $out/share/vscode/extensions/meta.pyrefly/bin/pyrefly
+  '';
+
+  meta = {
+    changelog = "https://github.com/meta/pyrefly/releases/tag/${finalAttrs.version}";
+    description = "A fast type checker and language server for Python";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=meta.pyrefly";
+    homepage = "https://pyrefly.org/";
+    maintainers = with lib.maintainers; [ chvp ];
+    license = lib.licenses.mit;
+  };
+})
