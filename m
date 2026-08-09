From: "LilDojd" <yawner@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glci: init at 0.7.0
Date: Sun, 09 Aug 2026 15:26:55 +0000
Message-ID: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
In-Reply-To: <550828@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828/commits/9ab30317f45a01a84d781e5d1fe8864938f0cf77
X-GitHub-Login: LilDojd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (openai/gpt-5.6-sol)
Signed-off-by: LilDojd <yawner@pm.me>
Change-Id: I8fd03f76fb383563c5b5b2400f77cea86a6a6964
---
 pkgs/by-name/gl/glci/package.nix | 105 +++++++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/gl/glci/package.nix

diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
new file mode 100644
index 000000000000..1a547f9afa33
--- /dev/null
+++ b/pkgs/by-name/gl/glci/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  fetchurl,
+  gitMinimal,
+  makeWrapper,
+  nix-update-script,
+  runtimeShell,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "glci";
+  version = "0.7.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    group = "gitlab-org/ci-cd";
+    owner = "runner-tools";
+    repo = "glci";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S6MvJIAQmRqrME+sl/2MUiQ2FsStbcn6lclxRY8s+X4=";
+  };
+
+  vendorHash = "sha256-XOpUoZGQy6eZxHIfi52Bfpwg5GKj0DUSPDG+vx02Hs4=";
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/glci" ];
+
+  ldflags = [
+    "-X gitlab.com/gitlab-org/ci-cd/runner-tools/glci/pkg/version.Commit=${finalAttrs.src.tag}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  postPatch = ''
+    substituteInPlace pkg/daemon/endpoint_test.go \
+      --replace-fail "#!/bin/sh" "#!${runtimeShell}" \
+      --replace-fail "/usr/bin/env" "env" \
+      --replace-fail "/bin/cat" "cat"
+
+    # The sandbox blocks the remote include used by this test fixture.
+    cp ${
+      fetchurl {
+        url = "https://gitlab.com/gitlab-org/frontend/untamper-my-lockfile/-/raw/bea592e045f9f97ae4929f7de592834aa6c8e306/templates/merge_request_pipelines.yml";
+        hash = "sha256-BozLjE+uzwZJEC5jBWZoJ+ZfvcTiBlj80d0CsVi+ZsI=";
+      }
+    } pkg/config/testdata/gitlab/raw/.gitlab/ci/untamper-my-lockfile.yml
+    substituteInPlace pkg/config/testdata/gitlab/raw/.gitlab-ci.yml \
+      --replace-fail \
+        "remote: 'https://gitlab.com/gitlab-org/frontend/untamper-my-lockfile/-/raw/main/templates/merge_request_pipelines.yml'" \
+        "local: .gitlab/ci/untamper-my-lockfile.yml"
+  '';
+
+  # Source archives lack the Git metadata required by pkg/variables tests.
+  preCheck = ''
+    git init --quiet --initial-branch=main
+    git config user.email glci-tests@example.invalid
+    git config user.name "glci tests"
+    git add .
+    git commit --quiet --message "Test fixture"
+    git remote add origin https://gitlab.com/gitlab-org/ci-cd/runner-tools/glci.git
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    # We do not set trimpath for tests, in case they reference test assets
+    export GOFLAGS=''${GOFLAGS//-trimpath/}
+
+    go test ./...
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/glci --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Run GitLab CI/CD pipelines locally";
+    homepage = "https://gitlab.com/gitlab-org/ci-cd/runner-tools/glci";
+    changelog = "https://glci-e20136.gitlab.io/changelog/v${finalAttrs.version}/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      faukah
+      lildojd
+    ];
+    mainProgram = "glci";
+  };
+})
