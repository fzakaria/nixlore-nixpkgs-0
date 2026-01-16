From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godap: init at 2.12.2
Date: Fri, 16 Jan 2026 10:45:54 +0000
Message-ID: <480662.patch.713605ce495d@nixpkgs.nixlore.dev>
In-Reply-To: <480662@nixpkgs.nixlore.dev>
References: <480662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480662/commits/713605ce495dd9ad910425dd7396e5002dcc6839
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godap/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/go/godap/package.nix

diff --git a/pkgs/by-name/go/godap/package.nix b/pkgs/by-name/go/godap/package.nix
new file mode 100644
index 000000000000..1348f9381ae2
--- /dev/null
+++ b/pkgs/by-name/go/godap/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  installShellFiles,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "godap";
+  version = "2.12.2";
+
+  src = fetchFromGitHub {
+    owner = "Macmod";
+    repo = "godap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8Xlf9VL1rJ7PMk8dRia0bmYkx1gCstnp/Sv9FO1BxSw=";
+  };
+
+  vendorHash = "sha256-wqBpsZdfU9xOGKbspWYq8A6xmCrIQrKFhx4s7M6K6/M=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+      --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
+      --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish) \
+      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal user interface (TUI) for LDAP";
+    homepage = "https://github.com/Macmod/godap";
+    changelog = "https://github.com/Macmod/godap/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kpbaks
+      mrdev023
+    ];
+    mainProgram = "godap";
+  };
+})
