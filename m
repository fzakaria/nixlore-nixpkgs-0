From: "Felipe Coury" <felipe.coury@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] red-editor: init at 0.12.0
Date: Sat, 07 Nov 2026 01:39:35 +0000
Message-ID: <584233.patch.1ee0a8c47d71@nixpkgs.nixlore.dev>
In-Reply-To: <584233@nixpkgs.nixlore.dev>
References: <584233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584233/commits/1ee0a8c47d71bf413a9a0dd6d31718b86beec4f6
X-GitHub-Login: fcoury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/red-editor/package.nix | 73 ++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/re/red-editor/package.nix

diff --git a/pkgs/by-name/re/red-editor/package.nix b/pkgs/by-name/re/red-editor/package.nix
new file mode 100644
index 000000000000..913517cc4d50
--- /dev/null
+++ b/pkgs/by-name/re/red-editor/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  makeWrapper,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "red-editor";
+  version = "0.12.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "codersauce";
+    repo = "red";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f2D3vN+NYOVMfHAnoOOihRM++dv1KjoJ6ivIlMswAkw=";
+  };
+
+  cargoHash = "sha256-v45W3bAlgIZGkjUUpRQUlI/T2JhmWrc7bpblbGqi+w0=";
+
+  cargoBuildFlags = [
+    "--package"
+    "red"
+    "--bin"
+    "red"
+  ];
+
+  # The full suite drives terminals and language servers; the self-check test
+  # covers the bundled plugin runtime without them.
+  cargoTestFlags = [
+    "--package"
+    "red"
+    "--test"
+    "self_check"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  # `red` is taken by the Red programming language and by GNU ed.
+  postInstall = ''
+    mv $out/bin/red $out/bin/red-editor
+    wrapProgram $out/bin/red-editor \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postInstallCheck = ''
+    export HOME=$(mktemp -d)
+    cd $HOME
+    NO_COLOR=1 $out/bin/red-editor --self-check | tail -n 1 | grep -Fx "red self-check ok"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modal terminal text editor with built-in Husk plugins";
+    homepage = "https://getred.dev";
+    changelog = "https://github.com/codersauce/red/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fcoury ];
+    mainProgram = "red-editor";
+    platforms = lib.platforms.unix;
+  };
+})
