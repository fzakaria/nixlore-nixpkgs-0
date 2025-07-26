From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerfmt: init at 0.3.7
Date: Sat, 26 Jul 2025 05:16:05 +0000
Message-ID: <428515.patch.ea03f15d3eb1@nixpkgs.nixlore.dev>
In-Reply-To: <428515@nixpkgs.nixlore.dev>
References: <428515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428515/commits/ea03f15d3eb12860cf0ebc16188f31095d86ac61
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dockerfmt/package.nix | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/do/dockerfmt/package.nix

diff --git a/pkgs/by-name/do/dockerfmt/package.nix b/pkgs/by-name/do/dockerfmt/package.nix
new file mode 100644
index 000000000000..a07d22af7c8a
--- /dev/null
+++ b/pkgs/by-name/do/dockerfmt/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dockerfmt";
+  version = "0.3.7";
+
+  src = fetchFromGitHub {
+    owner = "reteps";
+    repo = "dockerfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cNxPe0LOZyUxyw43fmTQeoxvXcT9K+not/3SvChBSx4=";
+  };
+
+  vendorHash = "sha256-fLGgvAxSAiVSrsnF7r7EpPKCOOD9jzUsXxVQNWjYq80=";
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dockerfmt \
+      --bash <($out/bin/dockerfmt completion bash) \
+      --fish <($out/bin/dockerfmt completion fish) \
+      --zsh <($out/bin/dockerfmt completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Dockerfile formatter: a modern dockfmt";
+    homepage = "https://github.com/reteps/dockerfmt";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mahyarmirrashed ];
+    mainProgram = "dockerfmt";
+  };
+})
