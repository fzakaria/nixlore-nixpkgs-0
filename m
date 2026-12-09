From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todocheck: init at 0.6.1
Date: Wed, 09 Dec 2026 07:42:37 +0000
Message-ID: <599724.patch.8a67289309c7@nixpkgs.nixlore.dev>
In-Reply-To: <599724@nixpkgs.nixlore.dev>
References: <599724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599724/commits/8a67289309c7655bb7abd57202e2170b7ea08535
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/presmihaylov/todocheck

Assisted-by: nix-init
---
 pkgs/by-name/to/todocheck/package.nix | 58 +++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/to/todocheck/package.nix

diff --git a/pkgs/by-name/to/todocheck/package.nix b/pkgs/by-name/to/todocheck/package.nix
new file mode 100644
index 000000000000..9fe44f2ae7ae
--- /dev/null
+++ b/pkgs/by-name/to/todocheck/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "todocheck";
+  version = "0.6.1";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "presmihaylov";
+    repo = "todocheck";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NXFRlwkx2ZYADIduBA0UYbbeclvMgP3UrYFJBsfWHHs=";
+  };
+
+  vendorHash = "sha256-qLCdKJVfy2Rb6KGOtLUmVgyJ2jsEJyNOo8l59e4wwPQ=";
+
+  excludedPackages = [
+    "testcases"
+    "testing/scenarios"
+  ];
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  checkFlags = [ "-skip=^TestHashTagTodosWithGithub$" ];
+
+  # Scenario tests expect the binary in the source root.
+  preCheck = ''
+    cp "$GOPATH/bin/todocheck" ./todocheck
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linter for annotated TODO comments";
+    homepage = "https://github.com/presmihaylov/todocheck";
+    changelog = "https://github.com/presmihaylov/todocheck/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "todocheck";
+  };
+})
