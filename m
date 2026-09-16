From: "Leonard" <25386154+leonard2901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hauler: init at 2.1.0
Date: Wed, 16 Sep 2026 15:53:31 +0000
Message-ID: <563954.patch.c890ce51ae82@nixpkgs.nixlore.dev>
In-Reply-To: <563954@nixpkgs.nixlore.dev>
References: <563954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563954/commits/c890ce51ae822cdde28d94bcd5bf393da7087529
X-GitHub-Login: leonard2901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 pkgs/by-name/ha/hauler/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ha/hauler/package.nix

diff --git a/pkgs/by-name/ha/hauler/package.nix b/pkgs/by-name/ha/hauler/package.nix
new file mode 100644
index 000000000000..0480d99c23e5
--- /dev/null
+++ b/pkgs/by-name/ha/hauler/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  testers,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "hauler";
+  version = "2.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hauler-dev";
+    repo = "hauler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8dELmDTkzcCcMQoA4+2l66o2unJhHMhq4HV8RYnn8h8=";
+  };
+
+  vendorHash = "sha256-KIaoSEY6sG67mgl6dzh3RtrNSJe1ZzgkN0/L9S/XviQ=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X hauler.dev/go/hauler/v2/internal/version.gitVersion=v${finalAttrs.version}"
+    "-X hauler.dev/go/hauler/v2/internal/version.gitTreeState=clean"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  # Skip test depending on network
+  checkFlags = [
+    "--skip"
+    "TestNewChart/should_fetch_a_remote_chart"
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd hauler \
+      --bash <($out/bin/hauler completion bash) \
+      --fish <($out/bin/hauler completion fish) \
+      --zsh <($out/bin/hauler completion zsh)
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "hauler version";
+      version = "v${finalAttrs.version}";
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9.]+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Airgap Swiss Army Knife";
+    homepage = "https://hauler.dev";
+    license = lib.licenses.asl20;
+    mainProgram = "hauler";
+    changelog = "https://github.com/hauler-dev/hauler/releases";
+    maintainers = [ lib.maintainers.leonard2901 ];
+  };
+})
