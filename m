From: "3nd3r1" <ender.spam.guru@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubin: init at 0.1.0
Date: Fri, 27 Nov 2026 12:49:11 +0000
Message-ID: <594083.patch.0e3958473985@nixpkgs.nixlore.dev>
In-Reply-To: <594083@nixpkgs.nixlore.dev>
References: <594083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594083/commits/0e3958473985a9a1079250a1a6961a7563c59557
X-GitHub-Login: 3nd3r1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubin/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubin/package.nix

diff --git a/pkgs/by-name/ku/kubin/package.nix b/pkgs/by-name/ku/kubin/package.nix
new file mode 100644
index 000000000000..af99abebb1a7
--- /dev/null
+++ b/pkgs/by-name/ku/kubin/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubin";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "3nd3r1";
+    repo = "kubin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CeWnbX+GConUo6RppOGphDbUY+QAj+J36EySN5joEB8=";
+  };
+
+  modRoot = "cli";
+
+  vendorHash = "sha256-ktWhId8XjhkrBc3YFldZBTSeUzjhbPjgGG2NARsyzRc=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/3nd3r1/kubin/cli/cmd.version=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/kubin
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kubin \
+      --bash <($out/bin/kubin completion bash) \
+      --fish <($out/bin/kubin completion fish) \
+      --zsh <($out/bin/kubin completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Capture a broken Kubernetes cluster with one command and share it as a link";
+    homepage = "https://github.com/3nd3r1/kubin";
+    changelog = "https://github.com/3nd3r1/kubin/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ _3nd3r1 ];
+    mainProgram = "kubin";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
