From: "Michael Bryniarski" <michael.bryniarski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdebug: init at 0.0.19
Date: Fri, 04 Sep 2026 05:48:05 +0000
Message-ID: <559748.patch.5534d347db4b@nixpkgs.nixlore.dev>
In-Reply-To: <559748@nixpkgs.nixlore.dev>
References: <559748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559748/commits/5534d347db4bb9f9424bb8f195b2b70a55196689
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iximiuz/cdebug/releases/tag/v0.0.19

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/cd/cdebug/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/cd/cdebug/package.nix

diff --git a/pkgs/by-name/cd/cdebug/package.nix b/pkgs/by-name/cd/cdebug/package.nix
new file mode 100644
index 000000000000..643447169e71
--- /dev/null
+++ b/pkgs/by-name/cd/cdebug/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  buildPackages,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cdebug";
+  version = "0.0.19";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "iximiuz";
+    repo = "cdebug";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F2Bsn2dH49Jn72ddYHbCv4FHSF+coXwHTe5x1ITqUTU=";
+  };
+
+  vendorHash = "sha256-cpjpwL9w3PRcIoYYdfHLELMNRS9HjemMgvzWJWkb/7g=";
+
+  # ./ci is a separate Go module holding the Dagger CI pipeline
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  # The only tests are end-to-end tests requiring a running Docker,
+  # containerd, or Kubernetes instance.
+  doCheck = false;
+
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/cdebug"
+        else
+          lib.getExe buildPackages.cdebug;
+    in
+    ''
+      installShellCompletion --cmd cdebug \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Swiss army knife of container debugging";
+    homepage = "https://github.com/iximiuz/cdebug";
+    changelog = "https://github.com/iximiuz/cdebug/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ northbymidwest ];
+    mainProgram = "cdebug";
+  };
+})
