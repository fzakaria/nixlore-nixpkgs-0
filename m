From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-vscode.vscode-speech: init at 0.16.0
Date: Wed, 14 Jan 2026 10:06:54 +0000
Message-ID: <479991.patch.ff1fd231481c@nixpkgs.nixlore.dev>
In-Reply-To: <479991@nixpkgs.nixlore.dev>
References: <479991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479991/commits/ff1fd231481cb284a2cf0ae04a818a5802eade31
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables speech-to-text and text-to-speech capabilities in VS Code.
---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../ms-vscode.vscode-speech/default.nix       | 77 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-speech/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 63f51f227243..a9ff8b314194 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3407,6 +3407,8 @@ let
 
       ms-vscode.vscode-js-profile-table = callPackage ./ms-vscode.vscode-js-profile-table { };
 
+      ms-vscode.vscode-speech = callPackage ./ms-vscode.vscode-speech { };
+
       ms-vscode-remote.remote-containers = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "remote-containers";
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-speech/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-speech/default.nix
new file mode 100644
index 000000000000..a92f471d2f06
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.vscode-speech/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  vscode-utils,
+  vscode-extension-update-script,
+  autoPatchelfHook,
+  stdenv,
+  alsa-lib,
+  libuuid,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef =
+    let
+      sources = {
+        "x86_64-linux" = {
+          arch = "linux-x64";
+          hash = "sha256-dZwOBehoYEqaYskvcPB55IKnG1CMToioyUJXlndqorA=";
+        };
+        "x86_64-darwin" = {
+          arch = "darwin-x64";
+          hash = "sha256-b6LobvVngC0TFuWTC9JBQrECkoX7ewLNCpCROkXHk20=";
+        };
+        "aarch64-linux" = {
+          arch = "linux-arm64";
+          hash = "sha256-/EaOfoubfq1ufwB7TTQ2hqmh1ZJiZ1+B6QeYu3MoFPI=";
+        };
+        "aarch64-darwin" = {
+          arch = "darwin-arm64";
+          hash = "sha256-JhZWNlGXljsjmT3/xDi9Z7I4a2vsi/9EkWYbnlteE98=";
+        };
+      };
+    in
+    {
+      name = "vscode-speech";
+      publisher = "ms-vscode";
+      version = "0.16.0";
+    }
+    // sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    alsa-lib
+    libuuid
+  ];
+
+  # Prevent fixup phase from shrinking RPATHs - we need the Release directory
+  # in the RPATH for dlopen to find libMicrosoft.CognitiveServices.Speech.extension.audio.sys.so
+  dontPatchELF = true;
+
+  # libMicrosoft.CognitiveServices.Speech.core.so uses dlopen to load audio.sys.so at runtime.
+  # autoPatchelfHook patches direct dependencies but can't detect dlopen calls,
+  # so we add the Release directory to RPATH.
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
+    "${placeholder "out"}/share/vscode/extensions/ms-vscode.vscode-speech/node_modules/@vscode/node-speech/build/Release"
+  ];
+
+  passthru.updateScript = vscode-extension-update-script { };
+
+  meta = {
+    description = "Enables speech-to-text and text-to-speech capabilities in VS Code";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-vscode.vscode-speech";
+    homepage = "https://github.com/microsoft/vscode";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ pathob ];
+  };
+}
