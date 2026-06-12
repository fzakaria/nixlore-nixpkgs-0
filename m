From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudquery: init at 6.36.1
Date: Fri, 12 Jun 2026 21:13:31 +0000
Message-ID: <531153.patch.2985ed912bba@nixpkgs.nixlore.dev>
In-Reply-To: <531153@nixpkgs.nixlore.dev>
References: <531153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531153/commits/2985ed912bba646a5446788c97fbb3fba1b8ea20
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudquery/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudquery/package.nix

diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
new file mode 100644
index 000000000000..08f046705476
--- /dev/null
+++ b/pkgs/by-name/cl/cloudquery/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cloudquery";
+  version = "6.36.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cloudquery";
+    repo = "cloudquery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-D0gciTH5OwYXBPabOmn6bMHyWZwS6y5uAQIdNS+WugE=";
+  };
+
+  modRoot = "cli";
+
+  vendorHash = "sha256-gY/FQ71Nwk9i7QXgMmOVlJe9lEW9ViPZ3Eh1NusIizE=";
+
+  subPackages = [
+    "."
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/cloudquery/cloudquery/cli/v${lib.versions.major finalAttrs.version}/cmd.Version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    versionCheckHook
+  ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/cloudquery
+
+    installShellCompletion --cmd cloudquery \
+       --bash <($out/bin/cloudquery completion bash) \
+       --fish <($out/bin/cloudquery completion fish) \
+       --zsh <($out/bin/cloudquery completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Data pipelines for cloud config and security data";
+    homepage = "https://github.com/cloudquery/cloudquery";
+    changelog = "https://github.com/cloudquery/cloudquery/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+    mainProgram = "cloudquery";
+  };
+})
