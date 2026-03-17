From: "Kalle Virtaneva" <kallev@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] betterleaks: init at 1.1.1
Date: Tue, 17 Mar 2026 23:38:24 +0000
Message-ID: <500863.patch.101bc3041979@nixpkgs.nixlore.dev>
In-Reply-To: <500863@nixpkgs.nixlore.dev>
References: <500863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500863/commits/101bc304197985fd94e7dd673290363093f53157
X-GitHub-Login: kallevmercury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterleaks/package.nix | 65 +++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/be/betterleaks/package.nix

diff --git a/pkgs/by-name/be/betterleaks/package.nix b/pkgs/by-name/be/betterleaks/package.nix
new file mode 100644
index 000000000000..54df5aff27b4
--- /dev/null
+++ b/pkgs/by-name/be/betterleaks/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+  gitMinimal,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "betterleaks";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "betterleaks";
+    repo = "betterleaks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PJGFvm+QoExUMliL6rvBAKKjt8Ce5VZfQxCYbpXUXfU=";
+  };
+
+  vendorHash = "sha256-lIblIctRnq//ic+most3g9Ff92XhfqbFfHrLdI0beQQ=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/betterleaks/betterleaks/version.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    versionCheckHook
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd betterleaks \
+      --bash <($out/bin/betterleaks completion bash) \
+      --fish <($out/bin/betterleaks completion fish) \
+      --zsh <($out/bin/betterleaks completion zsh)
+  '';
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scan git repos (or files) for secrets";
+    longDescription = ''
+      Betterleaks is a secrets scanner that detects passwords, API keys, and
+      tokens in git repositories and files. It is a drop-in replacement for
+      gitleaks, built by the same authors with improved performance and
+      additional detection features.
+    '';
+    homepage = "https://github.com/betterleaks/betterleaks";
+    changelog = "https://github.com/betterleaks/betterleaks/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kallevmercury ];
+    mainProgram = "betterleaks";
+  };
+})
