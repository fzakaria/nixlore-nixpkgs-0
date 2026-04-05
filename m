From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termframe: init at 0.8.5
Date: Sun, 05 Apr 2026 04:18:59 +0000
Message-ID: <506863.patch.c51e86be7594@nixpkgs.nixlore.dev>
In-Reply-To: <506863@nixpkgs.nixlore.dev>
References: <506863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506863/commits/c51e86be7594d6c790a9e213cb65f6d5007a8152
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termframe/package.nix | 65 +++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/te/termframe/package.nix

diff --git a/pkgs/by-name/te/termframe/package.nix b/pkgs/by-name/te/termframe/package.nix
new file mode 100644
index 000000000000..4d14c2d63218
--- /dev/null
+++ b/pkgs/by-name/te/termframe/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  runCommand,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "termframe";
+  version = "0.8.5";
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-Ws+0L752D/ESOZJe9RU63TGlKfpGsS2DxKy+8uYmCfw=";
+
+  src = fetchFromGitHub {
+    owner = "pamburus";
+    repo = "termframe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7+odV1mkUtObSV8LiDJn5MmT3xBm42XScHulFk23KB4=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installManPage --name termframe.1 <($out/bin/termframe --man-page)
+
+    installShellCompletion --cmd termframe \
+     --bash <($out/bin/termframe --shell-completions bash) \
+     --fish <($out/bin/termframe --shell-completions fish) \
+     --zsh <($out/bin/termframe --shell-completions zsh)
+  '';
+
+  passthru = {
+    tests = {
+      echo = runCommand "${finalAttrs.pname}-tests-echo" { } ''
+        mkdir $out
+        ${finalAttrs.finalPackage}/bin/termframe --mode dark --font-family "My Test Font" --output "$out/hello.svg" -- echo 'Hello, World!'
+        grep --quiet 'Hello, World' "$out/hello.svg"
+        grep --quiet 'My Test Font' "$out/hello.svg"
+      '';
+    };
+    updateScript = nix-update-script { };
+  };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Terminal output SVG screenshot tool";
+    longDescription = "A non-interactive terminal emulator that executes a single command, renders its output in an internal virtual session, and exports a screenshot as an SVG file.";
+    homepage = "https://github.com/pamburus/termframe";
+    changelog = "https://github.com/pamburus/termframe/releases";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ ilai-deutel ];
+    mainProgram = "termframe";
+  };
+})
