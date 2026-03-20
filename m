From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar: init at 0.2.9
Date: Fri, 20 Mar 2026 21:46:46 +0000
Message-ID: <501774.patch.3742450c091f@nixpkgs.nixlore.dev>
In-Reply-To: <501774@nixpkgs.nixlore.dev>
References: <501774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501774/commits/3742450c091f35277b9a8fa9acfc842056b902e2
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/so/sonar/package.nix | 53 +++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/so/sonar/package.nix

diff --git a/pkgs/by-name/so/sonar/package.nix b/pkgs/by-name/so/sonar/package.nix
new file mode 100644
index 000000000000..6e84718373c3
--- /dev/null
+++ b/pkgs/by-name/so/sonar/package.nix
@@ -0,0 +1,53 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "sonar";
+  version = "0.2.9";
+
+  src = fetchFromGitHub {
+    owner = "RasKrebs";
+    repo = "sonar";
+    tag = "v${version}";
+    hash = "sha256-rEAc0lmpxxnaS1kwyPPW6LE4XxjAItIV/vjYTRm+Cvw=";
+  };
+
+  vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
+
+  __structuredAttrs = true;
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/raskrebs/sonar/internal/selfupdate.Version=v${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sonar \
+      --bash <($out/bin/sonar completion bash) \
+      --fish <($out/bin/sonar completion fish) \
+      --zsh <($out/bin/sonar completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for inspecting and managing services listening on localhost ports";
+    homepage = "https://github.com/RasKrebs/sonar";
+    changelog = "https://github.com/RasKrebs/sonar/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbek ];
+    mainProgram = "sonar";
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
