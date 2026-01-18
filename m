From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envdiff: init at 0.2.1
Date: Sun, 18 Jan 2026 19:00:19 +0000
Message-ID: <481387.patch.d713a4791fff@nixpkgs.nixlore.dev>
In-Reply-To: <481387@nixpkgs.nixlore.dev>
References: <481387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481387/commits/d713a4791fffc3f91dbfb06ce02c1658dc9eacda
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envdiff/package.nix | 59 +++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/en/envdiff/package.nix

diff --git a/pkgs/by-name/en/envdiff/package.nix b/pkgs/by-name/en/envdiff/package.nix
new file mode 100644
index 000000000000..7bff10a821c7
--- /dev/null
+++ b/pkgs/by-name/en/envdiff/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "envdiff";
+  version = "0.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "GBerghoff";
+    repo = "envdiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0XOUk9C5xOM+4530HoU43yfAnSW/Uw1MMln8DJI/fWc=";
+  };
+
+  vendorHash = "sha256-FQBp6kd/rOKdfleOrfW/gEbyTjGQhdDKhkFvLFFqyq0=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Shells out to `sysctl` (/usr/sbin) which is not available in the sandbox:
+    # MemoryGB should be positive
+    "-skip=^TestSystemCollector_Collect$"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd envdiff \
+      --bash <($out/bin/envdiff completion bash) \
+      --fish <($out/bin/envdiff completion fish) \
+      --zsh <($out/bin/envdiff completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cli tool to snapshot and diff environments - helping find the differences that matter";
+    homepage = "https://github.com/GBerghoff/envdiff";
+    changelog = "https://github.com/GBerghoff/envdiff/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "envdiff";
+  };
+})
