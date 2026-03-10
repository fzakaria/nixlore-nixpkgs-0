From: "replicapra" <154707993+replicapra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-enhance: init at 0.5.1
Date: Tue, 10 Mar 2026 01:07:34 +0000
Message-ID: <498410.patch.52dab99f6c6e@nixpkgs.nixlore.dev>
In-Reply-To: <498410@nixpkgs.nixlore.dev>
References: <498410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498410/commits/52dab99f6c6ed7e410217d106098baf39d5e4816
X-GitHub-Login: replicapra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dlvhdr/gh-enhance/releases

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/gh/gh-enhance/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-enhance/package.nix

diff --git a/pkgs/by-name/gh/gh-enhance/package.nix b/pkgs/by-name/gh/gh-enhance/package.nix
new file mode 100644
index 000000000000..4491492d7ff4
--- /dev/null
+++ b/pkgs/by-name/gh/gh-enhance/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+  stdenv,
+  writableTmpDirAsHomeHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gh-enhance";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "dlvhdr";
+    repo = "gh-enhance";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IHtI8wnPLMkqxdBFXqkt6inYMOIqKjdTKdZbTxIhPzo=";
+  };
+
+  vendorHash = "sha256-rgql0vsHAzWeubw4EYBu/yPmm2QeADsIeACWsbcWtSk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/dlvhdr/gh-enhance/cmd.Version=${finalAttrs.version}"
+  ];
+
+  checkFlags = [
+    # requires network
+    "-skip=TestFullOutput"
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  doInstallCheck = true;
+  nativeBuildInputs = [ installShellFiles ];
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gh-enhance \
+      --bash <($out/bin/gh-enhance completion bash) \
+      --fish <($out/bin/gh-enhance completion fish) \
+      --zsh <($out/bin/gh-enhance completion zsh)
+  '';
+  meta = {
+    changelog = "https://github.com/dlvhdr/gh-enhance/releases/tag/${finalAttrs.src.rev}";
+    description = "Terminal UI for GitHub Actions";
+    homepage = "https://www.gh-dash.dev/enhance";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ replicapra ];
+    mainProgram = "gh-enhance";
+  };
+})
