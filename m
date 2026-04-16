From: "Adam Simpson" <adam@adamsimpson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcx: init at 0.2.7
Date: Thu, 16 Apr 2026 18:15:41 +0000
Message-ID: <510670.patch.e03c858e5097@nixpkgs.nixlore.dev>
In-Reply-To: <510670@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670/commits/e03c858e5097bb8ef63d79a7e56864c73d9cb54e
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A CLI for managing Grafana Cloud resources.
---
 pkgs/by-name/gc/gcx/package.nix | 55 +++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gc/gcx/package.nix

diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
new file mode 100644
index 000000000000..09203dc567be
--- /dev/null
+++ b/pkgs/by-name/gc/gcx/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gcx";
+  version = "0.2.7";
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "gcx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M4qZghOhEq8WgGeJkTB1Ff+RBs2KD8ZLr/zVpX0CB28=";
+  };
+
+  vendorHash = "sha256-fgPyTVN7acPiRls038sINZwiEBs5dZXGXtB+c6CUUVw=";
+
+  subPackages = [ "cmd/gcx" ];
+
+  ldflags = [
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gcx \
+      --bash <($out/bin/gcx completion bash) \
+      --fish <($out/bin/gcx completion fish) \
+      --zsh <($out/bin/gcx completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Grafana Cloud CLI";
+    homepage = "https://github.com/grafana/gcx";
+    changelog = "https://github.com/grafana/gcx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "gcx";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ asimpson ];
+  };
+})
