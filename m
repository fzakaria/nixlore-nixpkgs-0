From: "fe3dback" <fe3dback@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-arch-lint: init at 1.13.0
Date: Mon, 22 Sep 2025 14:35:15 +0000
Message-ID: <445236.patch.37676209d136@nixpkgs.nixlore.dev>
In-Reply-To: <445236@nixpkgs.nixlore.dev>
References: <445236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445236/commits/37676209d136a0277c88f563f1321f3c7bbfa466
X-GitHub-Login: fe3dback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-arch-lint/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/go/go-arch-lint/package.nix

diff --git a/pkgs/by-name/go/go-arch-lint/package.nix b/pkgs/by-name/go/go-arch-lint/package.nix
new file mode 100644
index 000000000000..66089852b435
--- /dev/null
+++ b/pkgs/by-name/go/go-arch-lint/package.nix
@@ -0,0 +1,63 @@
+{
+  # go-arch-lint has historically required code changes to support new versions of
+  # go so always use the latest specific go version that go-arch-lint supports
+  # rather than buildGoLatestModule.
+  # This can be bumped when the release notes of go-arch-lint detail support for
+  # new version of go.
+  buildGo125Module,
+  buildPackages,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+}:
+
+buildGo125Module (finalAttrs: {
+  pname = "go-arch-lint";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "fe3dback";
+    repo = "go-arch-lint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TtYeowoL8NEOw1coiLHJ/epcFMaxT4zsBSsnLgmhKDc=";
+  };
+
+  vendorHash = "sha256-2n7OjF4gl+qq9M5EtU0nmgWwRPZ3YvmLQDAgJ8w9S1M=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/fe3dback/go-arch-lint/internal/app.Version=${finalAttrs.version}"
+    "-X github.com/fe3dback/go-arch-lint/internal/app.CommitHash=v${finalAttrs.version}"
+    "-X github.com/fe3dback/go-arch-lint/internal/app.BuildTime=19700101-00:00:00"
+  ];
+
+  postInstall =
+    let
+      goarchlintBin =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out"
+        else
+          lib.getBin buildPackages.go-arch-lint;
+    in
+    ''
+      installShellCompletion --cmd go-arch-lint \
+        --bash <(${goarchlintBin}/bin/go-arch-lint completion bash) \
+        --fish <(${goarchlintBin}/bin/go-arch-lint completion fish) \
+        --zsh <(${goarchlintBin}/bin/go-arch-lint completion zsh)
+    '';
+
+  meta = {
+    description = "GoLang architecture linter (checker) tool. Will check all project import path and compare with arch rules defined in yml file";
+    homepage = "https://github.com/fe3dback/go-arch-lint";
+    changelog = "https://github.com/fe3dback/go-arch-lint/releases/tag/v${finalAttrs.version}";
+    mainProgram = "go-arch-lint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fe3dback
+    ];
+  };
+})
