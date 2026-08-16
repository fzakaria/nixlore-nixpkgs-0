From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Sun, 16 Aug 2026 07:19:57 +0000
Message-ID: <553241.patch.15e2a36584dd@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241/commits/15e2a36584dd5463052bf5bdd0a3f5cc8febc66f
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     |   2 +
 .../extensions/ocamlpro.superbol/default.nix  | 102 ++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 87948726651b..c3cb299341e6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3728,6 +3728,8 @@ let
 
       nsd.vscode-epics = callPackage ./nsd.vscode-epics { };
 
+      ocamlpro.superbol = callPackage ./ocamlpro.superbol { };
+
       ocamllabs.ocaml-platform = buildVscodeMarketplaceExtension {
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/ocamllabs.ocaml-platform/changelog";
diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
new file mode 100644
index 000000000000..2bbf39d23064
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenv,
+  fetchNpmDeps,
+  ocamlPackages,
+  vscode-utils,
+  npmHooks,
+  nodejs-slim,
+  llvmPackages_20,
+  dune_3,
+  pkg-config,
+  libsecret,
+  vsce,
+}:
+
+let
+  vsixStdenv = if stdenv.cc.isClang then llvmPackages_20.stdenv else stdenv;
+  vsix = vsixStdenv.mkDerivation (finalAttrs: {
+    name = "superbol-studio-oss-${finalAttrs.version}.vsix";
+    pname = "superbol-studio-oss-vsix";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    inherit (ocamlPackages.superbol-studio-oss) version src patches;
+
+    prePatch = ''
+      rm -rf import/gnucobol*
+    '';
+
+    # [ERROR] Big integer literals are not available in the configured target environment ("es2015")
+    postPatch = ''
+      substituteInPlace Makefile.vsix-rules \
+        --replace-fail '--target=es6' '--target=es2020'
+    '';
+
+    npmDeps = fetchNpmDeps {
+      name = "${finalAttrs.pname}-npm-deps";
+      inherit (finalAttrs) src;
+      hash = "sha256-7wu+iPsVUz9qVFZonF7pGrrwSPyGdFWOonUttWe53lM=";
+    };
+
+    nativeBuildInputs = [
+      nodejs-slim
+      nodejs-slim.npm
+      nodejs-slim.python
+      npmHooks.npmConfigHook
+      ocamlPackages.ocaml
+      ocamlPackages.gen_js_api
+      ocamlPackages.js_of_ocaml
+      dune_3
+      pkg-config
+      vsce
+    ];
+
+    buildInputs = [
+      ocamlPackages.superbol-studio-oss
+      libsecret
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      # Taken from the steps of `make compile` in the upstream repo
+      make build-release DUNE=dune LINKING_MODE=static
+      ln -s ${lib.getExe ocamlPackages.superbol-studio-oss} _dist
+      vsce package --no-git-tag-version	--no-update-package-json \
+        --out package.vsix "$version"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -m644 package.vsix $out
+      runHook postInstall
+    '';
+  });
+in
+vscode-utils.buildVscodeExtension (finalAttrs: {
+  pname = "superbol-studio-oss";
+  inherit (finalAttrs.src) version;
+
+  vscodeExtPublisher = "OCamlPro";
+  vscodeExtName = "SuperBOL";
+  vscodeExtUniqueId = "${finalAttrs.vscodeExtPublisher}.${finalAttrs.vscodeExtName}";
+
+  src = vsix;
+
+  passthru = {
+    vsix = finalAttrs.src;
+  };
+
+  meta = {
+    description = "Visual Studio Code extension for COBOL";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=OCamlPro.SuperBOL";
+    homepage = "https://superbol.eu/en";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sempiternal-aurora ];
+    teams = [ lib.teams.ngi ];
+  };
+})
