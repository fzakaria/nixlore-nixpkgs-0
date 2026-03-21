From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmk-cli: init at 0.5.0
Date: Sat, 21 Mar 2026 13:02:58 +0000
Message-ID: <501939.patch.7e305c5e6ab2@nixpkgs.nixlore.dev>
In-Reply-To: <501939@nixpkgs.nixlore.dev>
References: <501939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501939/commits/7e305c5e6ab2e1911dc124816efba8a7eb035980
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zm/zmk-cli/package.nix | 76 +++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/zm/zmk-cli/package.nix

diff --git a/pkgs/by-name/zm/zmk-cli/package.nix b/pkgs/by-name/zm/zmk-cli/package.nix
new file mode 100644
index 000000000000..9d1f8b98c757
--- /dev/null
+++ b/pkgs/by-name/zm/zmk-cli/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  python3Packages,
+  versionCheckHook,
+  fetchPypi,
+  installShellFiles,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "zmk-cli";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "zmk";
+    inherit (finalAttrs) version;
+    hash = "sha256-DxTr146+6Fq1TGgig5t1FzB54ojytr1E3D8oUcM/Eoc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools-scm
+    installShellFiles
+  ];
+
+  dependencies = with python3Packages; [
+    dacite
+    giturlparse
+    mako
+    rich
+    ruamel-yaml
+    shellingham
+    typer
+    west
+    click
+  ];
+
+  # nixpkgs dependencies are too fresh but seem to work just fine
+  pythonRelaxDeps = true;
+
+  postPatch = ''
+    cat ./zmk/repo.py
+    substituteInPlace ./zmk/repo.py --replace-fail \
+      '[sys.executable, "-m", "west", *args]' \
+      '["${python3Packages.west}/bin/west", *args]'
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd zmk \
+      --bash <(_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1 $out/bin/zmk --show-completion bash) \
+      --zsh <(_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1 $out/bin/zmk --show-completion zsh) \
+      --fish <(_TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1 $out/bin/zmk --show-completion fish)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "zmk";
+    description = "Command line tool for ZMK Firmware";
+    homepage = "https://zmk.dev/docs/zmk-cli";
+    changelog = "https://github.com/zmkfirmware/zmk-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.progrm_jarvis ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
