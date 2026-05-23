From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocm-cli: init at 0.42.0
Date: Sat, 23 May 2026 20:30:10 +0000
Message-ID: <523457.patch.c2b4997d4de8@nixpkgs.nixlore.dev>
In-Reply-To: <523457@nixpkgs.nixlore.dev>
References: <523457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523457/commits/c2b4997d4de8c13ee9f0d2ecc63276e5fc1a9ee7
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 63 +++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocm-cli/package.nix

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
new file mode 100644
index 000000000000..6fa10cd028ba
--- /dev/null
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "ocm-cli";
+  version = "0.42.0";
+
+  src = fetchFromGitHub {
+    owner = "open-component-model";
+    repo = "ocm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c0xQB/OhVcRM2nY4M6NQrfIZPuPKoTClMs0sZ64s2iY=";
+  };
+
+  vendorHash = "sha256-zKIuued0MwEkQoOsRC98frEsEsFd+WCiz0fGRvH00lQ=";
+
+  subPackages = [
+    "cmds/ocm"
+    "cmds/cliplugin"
+    "cmds/demoplugin"
+    "cmds/ecrplugin"
+    "cmds/subcmdplugin"
+    "cmds/jfrogplugin"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/open-component-model/ocm/pkg/version.version=${finalAttrs.version}"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ocm \
+      --bash <($out/bin/ocm completion bash) \
+      --zsh <($out/bin/ocm completion zsh) \
+      --fish <($out/bin/ocm completion fish)
+  '';
+
+  meta = {
+    description = "Open Component Model (OCM) is an open standard to describe software bills of delivery (SBOD)";
+    longDescription = ''
+      OCM is a technology-agnostic and machine-readable format focused on the software artifacts that must be delivered for software products.
+      The specification is also used to express metadata needed for security, compliance, and certification purpose.
+    '';
+    homepage = "https://ocm.software";
+    changelog = "https://github.com/open-component-model/ocm/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ h0nIg ];
+    mainProgram = "ocm";
+    platforms = lib.platforms.unix;
+  };
+})
