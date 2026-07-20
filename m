From: "Lorentz Lasson" <lasson.lorentz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fpcloud: init at 0.131.0
Date: Mon, 20 Jul 2026 09:32:35 +0000
Message-ID: <543783.patch.1c614a3e4217@nixpkgs.nixlore.dev>
In-Reply-To: <543783@nixpkgs.nixlore.dev>
References: <543783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543783/commits/1c614a3e4217a612f2ebf51c401ee9bad8f55d5d
X-GitHub-Login: phelian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/fp/fpcloud/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/fp/fpcloud/package.nix

diff --git a/pkgs/by-name/fp/fpcloud/package.nix b/pkgs/by-name/fp/fpcloud/package.nix
new file mode 100644
index 000000000000..a20c56421f17
--- /dev/null
+++ b/pkgs/by-name/fp/fpcloud/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+}:
+buildGoModule (finalAttrs: {
+  pname = "fpcloud";
+  version = "0.131.0";
+
+  src = fetchFromGitHub {
+    owner = "fogpipe";
+    repo = "cloud-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wm8HUXYZ+Vj/OaAngdVU0MCeyrzZJ0gv4hp34QCrztg=";
+  };
+
+  vendorHash = "sha256-txsSh5vq1/5bXC55My+vYTr7nGnRE6d18tY3UUvyfnM=";
+
+  subPackages = [ "cmd/fpcloud" ];
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd fpcloud \
+      --bash <($out/bin/fpcloud completion bash) \
+      --zsh <($out/bin/fpcloud completion zsh) \
+      --fish <($out/bin/fpcloud completion fish)
+  '';
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/fogpipe/cloud-cli/pkg/cli.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Command-line interface for the Fogpipe Cloud platform";
+    homepage = "https://github.com/fogpipe/cloud-cli";
+    changelog = "https://github.com/fogpipe/cloud-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      phelian
+      lorentzlasson
+    ];
+    mainProgram = "fpcloud";
+    platforms = lib.platforms.unix;
+  };
+})
