From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: init at 0.1.8
Date: Sun, 08 Feb 2026 03:51:24 +0000
Message-ID: <488197.patch.25d299f5b4c1@nixpkgs.nixlore.dev>
In-Reply-To: <488197@nixpkgs.nixlore.dev>
References: <488197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488197/commits/25d299f5b4c1d39d161a2a7bae745496f0e24a94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca61733a2ecd5d23a931e75cdef06b68121dec4f)
---
 pkgs/by-name/ti/tirith/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ti/tirith/package.nix

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
new file mode 100644
index 000000000000..78e25428bd95
--- /dev/null
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -0,0 +1,54 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  installShellFiles,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (final: {
+  pname = "tirith";
+  version = "0.1.8";
+  src = fetchFromGitHub {
+    owner = "sheeki03";
+    repo = "tirith";
+    tag = "v${final.version}";
+    hash = "sha256-B/NiA7tag66wCvJMCX8oNeDiJDZVdPgOg8dhSaIGAJs=";
+  };
+
+  cargoHash = "sha256-DKVuZuBQ1RAfcuwSdaTq4ke6qjTXe99kPcbPz25SCPM=";
+
+  cargoBuildFlags = [
+    "-p"
+    "tirith"
+  ];
+
+  checkFlags = [
+    # requires a fully functional shell environment, generating init scripts needs a patch under nix to work at build time
+    "--skip=init_bash_output"
+    "--skip=init_zsh_output"
+  ];
+
+  nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    installShellFiles
+  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tirith \
+      --bash <("$out/bin/tirith" completions bash) \
+      --zsh <("$out/bin/tirith" completions zsh) \
+      --fish <("$out/bin/tirith" completions fish)
+  '';
+
+  meta = {
+    description = "Shell security tool that guards against homograph URL attacks, pipe-to-shell exploits, and other command-line threats before they execute";
+    homepage = "https://github.com/sheeki03/tirith";
+    changelog = "https://github.com/sheeki03/tirith/blob/${final.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ toasteruwu ];
+    platforms = lib.platforms.unix;
+    mainProgram = "tirith";
+  };
+})
