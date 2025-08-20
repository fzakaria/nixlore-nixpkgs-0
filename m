From: "cupcakearmy" <hi@nicco.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nvs: init at 1.10.6
Date: Wed, 20 Aug 2025 16:39:32 +0000
Message-ID: <435318.patch.f7e138fd8db1@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/f7e138fd8db1f45b9387096b5ffee88bfed64f92
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvs/package.nix | 50 +++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvs/package.nix

diff --git a/pkgs/by-name/nv/nvs/package.nix b/pkgs/by-name/nv/nvs/package.nix
new file mode 100644
index 000000000000..a445c397b79c
--- /dev/null
+++ b/pkgs/by-name/nv/nvs/package.nix
@@ -0,0 +1,50 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  writableTmpDirAsHomeHook,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nvs";
+  version = "1.10.6";
+
+  src = fetchFromGitHub {
+    owner = "y3owk1n";
+    repo = "nvs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hqIauWbAsWbD7P58BGnj6NlLtfuaR5YxOLgPOrpN++w=";
+  };
+
+  vendorHash = "sha256-l2FdnXA+vKVRekcIKt1R+MxppraTsmo0b/B7RNqnxjA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # Completions
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+  postInstall = ''
+    installShellCompletion --cmd nvs \
+      --bash <($out/bin/nvs completion bash) \
+      --fish <($out/bin/nvs completion fish) \
+      --zsh <($out/bin/nvs completion zsh)
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    mainProgram = "nvs";
+    description = "Lightweight Neovim Version & Config Manager CLI tool to install, switch, list, uninstall, and reset Neovim versions";
+    homepage = "https://github.com/y3owk1n/nvs";
+    changelog = "https://github.com/y3owk1n/nvs/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cupcakearmy
+    ];
+  };
+})
