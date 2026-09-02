From: "kanywst" <45947799+kanywst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] y509: init at 1.15.0
Date: Wed, 02 Sep 2026 15:09:11 +0000
Message-ID: <559182.patch.7683b148cf2e@nixpkgs.nixlore.dev>
In-Reply-To: <559182@nixpkgs.nixlore.dev>
References: <559182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559182/commits/7683b148cf2eb8e65a38797242fcdda628ef88cd
X-GitHub-Login: kanywst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y5/y509/package.nix | 67 ++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/y5/y509/package.nix

diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
new file mode 100644
index 000000000000..6e9cc4dc2cc4
--- /dev/null
+++ b/pkgs/by-name/y5/y509/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "y509";
+  version = "1.15.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kanywst";
+    repo = "y509";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7fpFf3zzTScVbypAYAaVeIwuTRtnlNLyYRVzBAoQhu8=";
+  };
+
+  vendorHash = "sha256-3zjHwlh5ZiyU0UCEYZ42TBQ9MTvBoYd2LJhGANmPXbo=";
+
+  subPackages = [ "cmd/y509" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-X=github.com/kanywst/y509/internal/version.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    installManPage man/man1/y509.1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd y509 \
+      --bash <($out/bin/y509 completion bash) \
+      --fish <($out/bin/y509 completion fish) \
+      --zsh <($out/bin/y509 completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for inspecting and validating X.509 certificate chains";
+    longDescription = ''
+      y509 verifies a certificate chain against the system trust store and
+      separately reports how the chain was served: a missing intermediate, a
+      redundant root, or certificates sent out of order. Chains can be read
+      from PEM/DER files, from stdin, or from a live server, including behind
+      STARTTLS. The validate subcommand exits non-zero on anything a TLS client
+      would reject, with optional JSON output for CI.
+    '';
+    homepage = "https://github.com/kanywst/y509";
+    changelog = "https://github.com/kanywst/y509/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kanywst ];
+    mainProgram = "y509";
+  };
+})
