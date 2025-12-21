From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kilocode-cli: init at 0.18.0
Date: Sun, 21 Dec 2025 17:55:59 +0000
Message-ID: <473037.patch.26f89190d6de@nixpkgs.nixlore.dev>
In-Reply-To: <473037@nixpkgs.nixlore.dev>
References: <473037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473037/commits/26f89190d6decffc32071acf2dc333a84c47f0b9
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilocode-cli/package.nix | 93 ++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/ki/kilocode-cli/package.nix

diff --git a/pkgs/by-name/ki/kilocode-cli/package.nix b/pkgs/by-name/ki/kilocode-cli/package.nix
new file mode 100644
index 000000000000..2d600ce64577
--- /dev/null
+++ b/pkgs/by-name/ki/kilocode-cli/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  writableTmpDirAsHomeHook,
+  pnpmConfigHook,
+  pnpm,
+  unzip,
+  patchelf,
+  ripgrep,
+  versionCheckHook,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kilocode-cli";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "Kilo-Org";
+    repo = "kilocode";
+    tag = "cli-v${finalAttrs.version}";
+    hash = "sha256-zEhv/tcKMR9D+aTVxaw3LBjbEBpuy4o0cpV/vowOFSY=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-fTCuTAEYNyqitBvOafQyi3BDqI/O7u7yEhSPH7FVDUg=";
+  };
+
+  buildInputs = [
+    nodejs
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+    pnpmConfigHook
+    pnpm
+    nodejs
+    unzip
+    patchelf
+  ];
+
+  strictDeps = true;
+
+  env.npm_config_manage_package_manager_versions = "false";
+
+  buildPhase = ''
+    runHook preBuild
+
+    node --run cli:bundle
+    touch ./cli/dist/.env
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin/ $out/lib/node_modules/@kilocode/
+    mv ./cli/dist $out/lib/node_modules/@kilocode/cli
+    ln -s $out/lib/node_modules/@kilocode/cli/index.js $out/bin/kilocode
+    chmod +x $out/bin/kilocode
+
+    pushd $out/lib/node_modules/@kilocode/cli
+    rm node_modules/@vscode/ripgrep/bin/rg
+    ln -s ${ripgrep}/bin/rg node_modules/@vscode/ripgrep/bin/rg
+    popd
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=^cli-v(.+)$" ]; };
+  };
+
+  meta = {
+    description = "Terminal User Interface for Kilo Code";
+    homepage = "https://kilocode.ai/cli";
+    downloadPage = "https://www.npmjs.com/package/@kilocode/cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      xiaoxiangmoe
+    ];
+    mainProgram = "kilocode";
+  };
+})
