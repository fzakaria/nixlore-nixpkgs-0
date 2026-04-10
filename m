From: "t-monaghan" <tomaghan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multi-gitter: init at 0.63.0
Date: Fri, 10 Apr 2026 04:44:41 +0000
Message-ID: <508523.patch.9a8a7f7bf78b@nixpkgs.nixlore.dev>
In-Reply-To: <508523@nixpkgs.nixlore.dev>
References: <508523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508523/commits/9a8a7f7bf78b2639af8f86b95e41ccafc03acb9a
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multi-gitter/package.nix | 77 ++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/mu/multi-gitter/package.nix

diff --git a/pkgs/by-name/mu/multi-gitter/package.nix b/pkgs/by-name/mu/multi-gitter/package.nix
new file mode 100644
index 000000000000..2ecf2d69fb7b
--- /dev/null
+++ b/pkgs/by-name/mu/multi-gitter/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  stdenv,
+  testers,
+}:
+buildGoModule (finalAttrs: {
+  pname = "multi-gitter";
+  version = "0.63.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lindell";
+    repo = "multi-gitter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Uwq6xHOb8LvWdbkxbOVxE6O6o89O+ZGLgGeDFhj2/2s=";
+  };
+
+  vendorHash = "sha256-1D8OUCxp6ATmomWHbrtAk+pA18GOGytN6voS/ywk6Ak=";
+
+  # the below packages compile into development and testing utilities
+  excludedPackages = [
+    "tools/docs"
+    "tools/readme-docs"
+    "tests/scripts/adder"
+    "tests/scripts/changer"
+    "tests/scripts/manual-committer"
+    "tests/scripts/printer"
+    "tests/scripts/pwd"
+    "tests/scripts/remover"
+  ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  # These subtests assume macOS /private symlink resolution for TMPDIR,
+  # which doesn't hold in the Nix build sandbox.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=TestTable/go_custom_clone_dir_with_absolute_path|TestTable/cmd_custom_clone_dir_with_absolute_path"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=unknown"
+    "-X main.date=unknown"
+  ];
+
+  nativeBuildInputs = lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd multi-gitter \
+      --bash <($out/bin/multi-gitter completion bash) \
+      --fish <($out/bin/multi-gitter completion fish) \
+      --zsh <($out/bin/multi-gitter completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "multi-gitter version";
+  };
+
+  meta = {
+    description = "Update multiple repositories in bulk with one command";
+    homepage = "https://github.com/lindell/multi-gitter";
+    changelog = "https://github.com/lindell/multi-gitter/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ t-monaghan ];
+    mainProgram = "multi-gitter";
+  };
+})
