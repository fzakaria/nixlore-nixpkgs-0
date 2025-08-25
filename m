From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.shader-slang.slang-language-extension: init at 2.0.1
Date: Mon, 25 Aug 2025 19:33:04 +0000
Message-ID: <436862.patch.974b2de7dc8f@nixpkgs.nixlore.dev>
In-Reply-To: <436862@nixpkgs.nixlore.dev>
References: <436862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436862/commits/974b2de7dc8f59ba4ac9729c452834641f82849f
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../default.nix                               | 53 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6e155a6b10b7..81aaa8383f21 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4253,6 +4253,8 @@ let
         };
       };
 
+      shader-slang.slang-language-extension = callPackage ./shader-slang.slang-language-extension { };
+
       shardulm94.trailing-spaces = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "shardulm94";
diff --git a/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix b/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix
new file mode 100644
index 000000000000..c9ae98f75cab
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/shader-slang.slang-language-extension/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  shader-slang,
+  stdenv,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "slang-language-extension";
+    publisher = "shader-slang";
+    version = "2.0.1";
+    hash = "sha256-cMBFksLcEi3OmRpyuk/hMNo5HqsfGvWhheiLg6Dusn0=";
+  };
+
+  postInstall =
+    let
+      target =
+        {
+          "x86_64-linux" = "linux-x64";
+          "aarch64-linux" = "linux-arm64";
+          "x86_64-darwin" = "darwin-x64";
+          "aarch64-darwin" = "darwin-arm64";
+        }
+        .${stdenv.hostPlatform.system};
+    in
+    lib.concatLines (
+      [
+        "bin=$out/share/vscode/extensions/shader-slang.slang-language-extension/server/bin"
+        "rm -r $bin" # `bin/darwin-arm64` is present by default for some reason.
+        "mkdir -p $bin/${target}"
+      ]
+      # https://github.com/shader-slang/slang-vscode-extension/blob/v2.0.1/build_scripts/build-package.sh#L40-L43
+      ++ (map (path: "ln -s ${shader-slang}/${path} $bin/${target}/") [
+        "lib/libslang${stdenv.hostPlatform.extensions.library}"
+        "lib/libslang-glsl-module${stdenv.hostPlatform.extensions.library}"
+        "bin/slangd"
+      ])
+    );
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/shader-slang.slang-language-extension/changelog";
+    description = "Extension for the Slang Shading Language";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=shader-slang.slang-language-extension";
+    homepage = "https://github.com/shader-slang/slang-vscode-extension";
+    license = with lib.licenses; [
+      asl20
+      llvm-exception
+    ];
+    maintainers = with lib.maintainers; [ samestep ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
