From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-vscode.js-debug: init at 1.105.0
Date: Sat, 20 Dec 2025 16:10:25 +0000
Message-ID: <472736.patch.28b6037b96ac@nixpkgs.nixlore.dev>
In-Reply-To: <472736@nixpkgs.nixlore.dev>
References: <472736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472736/commits/28b6037b96ac11a3334c610204f6338c8f57a200
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../extensions/ms-vscode.js-debug/default.nix | 96 +++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 34d386b9ad52..6f9d8d28ecf3 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3327,6 +3327,8 @@ let
         };
       };
 
+      ms-vscode.js-debug = callPackage ./ms-vscode.js-debug { };
+
       ms-vscode.js-debug-companion = callPackage ./ms-vscode.js-debug-companion { };
 
       ms-vscode.hexeditor = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
new file mode 100644
index 000000000000..6b516d577745
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  libsecret,
+  cctools,
+  clang_20,
+  vscode-utils,
+  nix-update-script,
+}:
+
+let
+  vsix = stdenv.mkDerivation (finalAttrs: {
+    name = "vscode-js-debug-${finalAttrs.version}.vsix";
+    pname = "vscode-js-debug-vsix";
+    version = "1.105.0";
+
+    src = fetchFromGitHub {
+      owner = "microsoft";
+      repo = "vscode-js-debug";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-dYEINhJGrJFEq5422BEp3ups6vK0lpVW34GaYPMdfXk=";
+    };
+
+    npmDeps = fetchNpmDeps {
+      name = "${finalAttrs.pname}-npm-deps";
+      inherit (finalAttrs) src;
+      hash = "sha256-bBy0u6NaOAkX6vRJrRYYWUxCG6HM3h0PrzN6tZj5pVY=";
+    };
+    makeCacheWritable = true;
+
+    buildInputs = lib.optionals stdenv.isLinux [
+      libsecret
+    ];
+    nativeBuildInputs = [
+      nodejs
+      nodejs.python
+      npmHooks.npmConfigHook
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      cctools.libtool
+      clang_20 # clang_21 breaks @vscode/vsce's optional dependency keytar
+    ];
+
+    strictDeps = true;
+
+    postPatch = ''
+      substituteInPlace package.json \
+        --replace-fail "playwright install chromium --with-deps --only-shell" "echo playwright install chromium --with-deps --only-shell"
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      node --run compile -- package:hoist
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp ./js-debug.vsix $out
+      runHook postInstall
+    '';
+  });
+in
+vscode-utils.buildVscodeExtension (finalAttrs: {
+  pname = "vscode-js-debug";
+  inherit (finalAttrs.src) version;
+
+  vscodeExtPublisher = "ms-vscode";
+  vscodeExtName = "js-debug";
+  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
+
+  src = vsix;
+
+  passthru = {
+    vsix = finalAttrs.src;
+    updateScript = nix-update-script {
+      attrPath = "vscode-extensions.ms-vscode.js-debug.vsix";
+    };
+  };
+
+  meta = {
+    description = "An extension for debugging Node.js programs and Chrome";
+    homepage = "https://github.com/microsoft/vscode-js-debug";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-vscode.js-debug";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+  };
+})
