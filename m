From: "ZverGuy" <maximbel2003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] talm: init at 0.22.1
Date: Sun, 08 Feb 2026 10:46:27 +0000
Message-ID: <488273.patch.48514a537358@nixpkgs.nixlore.dev>
In-Reply-To: <488273@nixpkgs.nixlore.dev>
References: <488273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488273/commits/48514a53735816174300a8b75a7f6dca7799da10
X-GitHub-Login: kitsunoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cozystack/talm/releases/tag/v0.22.1
---
 pkgs/by-name/ta/talm/package.nix | 61 ++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ta/talm/package.nix

diff --git a/pkgs/by-name/ta/talm/package.nix b/pkgs/by-name/ta/talm/package.nix
new file mode 100644
index 000000000000..41d05681738e
--- /dev/null
+++ b/pkgs/by-name/ta/talm/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "talm";
+  version = "0.22.1";
+
+  src = fetchFromGitHub {
+    owner = "cozystack";
+    repo = "talm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I3rSpFCNMoA5tAp3WVLM6Ae7Vo8m+9px9fg7Fgw0/oA=";
+  };
+
+  vendorHash = "sha256-jDp1WVETDbCtSq+v0BrIiTqoR2cnmI7JXdy5ydnt5wA=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # go.mod requires 1.25.6 but nixpkgs has 1.25.5
+  preBuild = ''
+    substituteInPlace go.mod --replace-fail "go 1.25.6" "go 1.25.5"
+  '';
+
+  ldflags = [
+    "-s"
+    "-X main.Version=v${finalAttrs.version}"
+  ];
+
+  # Skip DNS test that fails in sandbox
+  checkFlags = [ "-skip=^TestRenderWithDNS$" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd talm \
+      --bash <($out/bin/talm completion bash) \
+      --fish <($out/bin/talm completion fish) \
+      --zsh <($out/bin/talm completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage Talos Linux the GitOps way";
+    homepage = "https://github.com/cozystack/talm";
+    changelog = "https://github.com/cozystack/talm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kitsunoff ];
+    mainProgram = "talm";
+  };
+})
