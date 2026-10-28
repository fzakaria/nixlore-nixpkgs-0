From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabian.heredia@mtrade.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oasdiff: init at 1.35.0
Date: Wed, 28 Oct 2026 19:12:23 +0000
Message-ID: <580200.patch.e0c1661c332c@nixpkgs.nixlore.dev>
In-Reply-To: <580200@nixpkgs.nixlore.dev>
References: <580200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580200/commits/e0c1661c332c9a3d9ca04c66feb655ce176c7d03
X-GitHub-Login: fabianhm-cicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A command-line tool for comparing OpenAPI specifications, identifying breaking API changes, and generating changelogs.

Homepage: https://www.oasdiff.com/
Upstream source: https://github.com/oasdiff/oasdiff/tree/v1.35.0

Assisted-by: GPT-6.1 Sol
---
 pkgs/by-name/oa/oasdiff/package.nix | 83 +++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/oa/oasdiff/package.nix

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
new file mode 100644
index 000000000000..a7daa48c5449
--- /dev/null
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+  stdenv,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oasdiff";
+  version = "1.35.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "oasdiff";
+    repo = "oasdiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Sd0uNzPFLKblnSivmNwRuTfHZa0uAQ9ztYaB+ze53QI=";
+  };
+
+  vendorHash = "sha256-ShHiN3pmMwZTc9Ai51CwWSXOKkxuUugbR9KOYZd4JIo=";
+
+  subPackages = [ "." ];
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/oasdiff/oasdiff/build.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+  nativeCheckInputs = [ gitMinimal ];
+
+  # The test suite starts local HTTP servers.
+  __darwinAllowLocalNetworking = true;
+
+  # subPackages selects only the executable, but tests live throughout the module.
+  checkPhase = ''
+    runHook preCheck
+
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+    go test -p "$NIX_BUILD_CORES" ./...
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/oasdiff \
+      --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd oasdiff \
+      --bash <($out/bin/oasdiff completion bash) \
+      --fish <($out/bin/oasdiff completion fish) \
+      --zsh <($out/bin/oasdiff completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Find breaking changes in OpenAPI specifications";
+    homepage = "https://github.com/oasdiff/oasdiff";
+    changelog = "https://github.com/oasdiff/oasdiff/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fabianhjr ];
+    mainProgram = "oasdiff";
+  };
+})
