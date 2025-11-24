From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghatm: init at 0.3.7
Date: Mon, 24 Nov 2025 18:29:18 +0000
Message-ID: <464645.patch.bc311b4c2924@nixpkgs.nixlore.dev>
In-Reply-To: <464645@nixpkgs.nixlore.dev>
References: <464645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464645/commits/bc311b4c29240929ef2051772ab00cf1e08f04ed
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghatm/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghatm/package.nix

diff --git a/pkgs/by-name/gh/ghatm/package.nix b/pkgs/by-name/gh/ghatm/package.nix
new file mode 100644
index 000000000000..ef5c780c0fab
--- /dev/null
+++ b/pkgs/by-name/gh/ghatm/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ghatm";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "suzuki-shunsuke";
+    repo = "ghatm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t8DjUHsbU1ovBaB2bINEG7gpm1MFQCnoanunfrrTKWU=";
+  };
+
+  vendorHash = "sha256-M0FOwsyXgNr05uofTZN6XcoWU/xaGVPE4ncyzddTKEI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ghatm \
+      --bash <($out/bin/ghatm completion bash) \
+      --zsh <($out/bin/ghatm completion zsh) \
+      --fish <($out/bin/ghatm completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/suzuki-shunsuke/ghatm/releases/tag/v${finalAttrs.version}";
+    description = "Set timeout-minutes to all GitHub Actions jobs";
+    homepage = "https://github.com/suzuki-shunsuke/ghatm";
+    license = lib.licenses.mit;
+    mainProgram = "ghatm";
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.all;
+  };
+})
