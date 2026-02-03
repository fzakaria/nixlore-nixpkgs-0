From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: init at 0.1.8
Date: Tue, 03 Feb 2026 21:51:51 +0000
Message-ID: <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
In-Reply-To: <486700@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700/commits/ca61733a2ecd5d23a931e75cdef06b68121dec4f
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
