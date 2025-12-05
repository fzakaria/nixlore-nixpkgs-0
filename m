From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.prettier.prettier-vscode: init at 12.0.7
Date: Fri, 05 Dec 2025 18:31:37 +0000
Message-ID: <468193.patch.545543af2e43@nixpkgs.nixlore.dev>
In-Reply-To: <468193@nixpkgs.nixlore.dev>
References: <468193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468193/commits/545543af2e43c168b57659b4832fb37d086085f6
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |  2 +
 .../prettier.prettier-vscode/default.nix      | 89 +++++++++++++++++++
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 34d386b9ad52..75df7d946038 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3762,6 +3762,8 @@ let
         };
       };
 
+      prettier.prettier-vscode = callPackage ./prettier.prettier-vscode { };
+
       prince781.vala = callPackage ./prince781.vala { };
 
       prisma.prisma = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix
new file mode 100644
index 000000000000..b5cbcd830be6
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  libsecret,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  clang_20,
+  vscode-utils,
+  nix-update-script,
+}:
+
+let
+  vsix = stdenv.mkDerivation (finalAttrs: {
+    name = "prettier-vscode-${finalAttrs.version}.vsix";
+    pname = "prettier-vscode-vsix";
+    version = "12.0.7";
+
+    src = fetchFromGitHub {
+      owner = "prettier";
+      repo = "prettier-vscode";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-pbUvgchOEWgBm0D5wdAPMfHouFdHZPEvCChD9JJf4Xk=";
+    };
+
+    npmDeps = fetchNpmDeps {
+      name = "${finalAttrs.pname}-npm-deps";
+      inherit (finalAttrs) src;
+      hash = "sha256-VcJ3mzuspML2z3EzAUi21tavPtI62/Jo3X8swnMXwOs=";
+    };
+
+    buildInputs = lib.optionals stdenv.isLinux [
+      libsecret
+    ];
+
+    nativeBuildInputs = [
+      nodejs
+      nodejs.python
+      npmHooks.npmConfigHook
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      clang_20 # clang_21 breaks @vscode/vsce's optional dependency keytar
+    ];
+
+    strictDeps = true;
+
+    env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
+
+    buildPhase = ''
+      runHook preBuild
+
+      node --run compile
+      npx @vscode/vsce package --out $out
+
+      runHook postBuild
+    '';
+  });
+in
+vscode-utils.buildVscodeExtension (finalAttrs: {
+  pname = "prettier-vscode";
+  inherit (finalAttrs.src) version;
+
+  vscodeExtPublisher = "prettier";
+  vscodeExtName = "prettier-vscode";
+  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
+
+  src = vsix;
+
+  passthru = {
+    vsix = finalAttrs.src;
+    updateScript = nix-update-script {
+      attrPath = "vscode-extensions.prettier.prettier-vscode.vsix";
+    };
+  };
+
+  meta = {
+    changelog = "https://marketplace.visualstudio.com/items/Prettier.prettier-vscode/changelog";
+    description = "Visual Studio Code extension for Prettier";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Prettier.prettier-vscode";
+    homepage = "https://github.com/prettier/prettier-vscode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+  };
+})
