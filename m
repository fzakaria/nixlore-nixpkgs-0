From: "ztfang" <ztfang@univista-isg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mihomo-king: init at 2.7.2
Date: Fri, 11 Dec 2026 03:33:33 +0000
Message-ID: <600606.patch.4f2c1652a496@nixpkgs.nixlore.dev>
In-Reply-To: <600606@nixpkgs.nixlore.dev>
References: <600606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600606/commits/4f2c1652a496d4428f9502d825334c25522c1568
X-GitHub-Login: jokergaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211033333.Iybh3s7-0B0SPhmGO_OLAeUXujmujmUXkcEgOztPPGQ@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/mi/mihomo-king/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/mi/mihomo-king/package.nix

diff --git a/pkgs/by-name/mi/mihomo-king/package.nix b/pkgs/by-name/mi/mihomo-king/package.nix
new file mode 100644
index 000000000000..135ff280ff54
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-king/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mihomo-king";
+  version = "2.7.2";
+
+  src = fetchFromGitHub {
+    owner = "jokergaming";
+    repo = "mihomo-king";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+xugTvI9LU1qwgVjHU+XEKj2ZZoCDn13XngRWCIVIw4=";
+  };
+
+  vendorHash = "sha256-cERBUF4PIgw6M9xuoB4dB2EYNGYyD6qWORlASioHFfk=";
+  subPackages = [ "." ];
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X mihomo-king/internal/cli.Version=v${finalAttrs.version}"
+  ];
+
+  # Tests execute generated scripts with a hard-coded /bin/sh.
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = ''
+    installShellCompletion --cmd mihomo-king \
+      --bash <("$out/bin/mihomo-king" completion bash) \
+      --zsh <("$out/bin/mihomo-king" completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Terminal UI and CLI for managing Mihomo, sing-box, and Xray";
+    homepage = "https://github.com/jokergaming/mihomo-king";
+    changelog = "https://github.com/jokergaming/mihomo-king/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jokergaming ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "mihomo-king";
+  };
+})
