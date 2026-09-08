From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokui: init at 0.12.0
Date: Tue, 08 Sep 2026 07:22:27 +0000
Message-ID: <561170.patch.3669b72f0fa2@nixpkgs.nixlore.dev>
In-Reply-To: <561170@nixpkgs.nixlore.dev>
References: <561170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561170/commits/3669b72f0fa291ec0bbcccf5e7013803c81ea171
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Co-authored-by: coolcuber <rpgeorg@clemson.edu>
---
 pkgs/by-name/to/tokui/package.nix | 87 +++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/to/tokui/package.nix

diff --git a/pkgs/by-name/to/tokui/package.nix b/pkgs/by-name/to/tokui/package.nix
new file mode 100644
index 000000000000..9efd89bdd328
--- /dev/null
+++ b/pkgs/by-name/to/tokui/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  gitMinimal,
+  tokei,
+  installShellFiles,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "tokui";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "zdyxry";
+    repo = "tokui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v87AVzzNXTll0X+KEeU8/4z/kDm9r0ETvTUaumB8Pc0=";
+  };
+
+  vendorHash = "sha256-Om+htWFDfimXmIufFgqdF4olX1mXGGsrAUi97VTkSzg=";
+
+  __structuredAttrs = true;
+
+  ldflags = [
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    tokei
+  ];
+
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"
+        else
+          lib.getExe buildPackages.tokui;
+    in
+    ''
+      installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    ''
+    + ''
+      wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            gitMinimal
+            tokei
+          ]
+        }
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Interactive TUI for visualizing code statistics from tokei";
+    mainProgram = "tokui";
+    homepage = "https://github.com/zdyxry/tokui";
+    changelog = "https://github.com/zdyxry/tokui/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20 # bundled copy of tokei uses this, pkg itself is mit
+    ];
+    maintainers = with lib.maintainers; [
+      kangazero
+    ];
+  };
+})
