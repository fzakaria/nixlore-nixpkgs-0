From: "airRnot1106" <62370527+airRnot1106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jactionlint: init at 2.3.0
Date: Sat, 10 Oct 2026 05:45:42 +0000
Message-ID: <572363.patch.f0bba4dd16c4@nixpkgs.nixlore.dev>
In-Reply-To: <572363@nixpkgs.nixlore.dev>
References: <572363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572363/commits/f0bba4dd16c4f699de8d0fffba8b441e60ce2c42
X-GitHub-Login: airRnot1106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jactionlint/package.nix | 86 +++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ja/jactionlint/package.nix

diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
new file mode 100644
index 000000000000..9dfdfe2aac4a
--- /dev/null
+++ b/pkgs/by-name/ja/jactionlint/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  bashInteractive,
+  gitMinimal,
+  shellcheck,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "jactionlint";
+  version = "2.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jdx";
+    repo = "jactionlint";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/gCh+9NmRDsoqrcLl287qxmpiLnb2hF3vb2KTNP+BXM=";
+  };
+
+  vendorHash = "sha256-SnP9Siop3zgGrVMuHU2IOqDkPKnfyJZVxUB/iBV8hIA=";
+
+  ldflags = [
+    "-s"
+    "-X"
+    "github.com/jdx/jactionlint/v${lib.versions.major finalAttrs.version}.version=${finalAttrs.version}"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    bashInteractive
+    gitMinimal
+    shellcheck
+  ];
+
+  # Some tests need a ".git" directory to find the project root, missing from fetchFromGitHub
+  preCheck = ''
+    git init -q
+  '';
+
+  postCheck = ''
+    rm -rf .git
+  '';
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Golden fixtures embed a zlib-compressed link; the compressed bytes vary by Go version
+        "TestMainGenerateOK"
+        "TestMainCheckOK"
+        "TestMainCheckQuietOK"
+        "TestUpdateOK"
+        # Golden fixtures expect the fallback "(devel)" version, but ldflags above sets a real one
+        "TestLinterFormatErrorMessageInSARIF"
+        "TestNoFixGoldens"
+        "TestOnlineCoverageGoldens"
+        # Needs real internet access, which the build sandbox does not provide
+        "TestFetchError/not_found"
+        "TestFetchRemoteYAML"
+        "TestWriteOutdatedActionAsJSONL"
+        "TestDetectNewRelease"
+        "TestDetectNoRelease/no_new_version.json"
+        "TestCouldNotFetch"
+        "TestFetchURL"
+      ];
+    in
+    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Static checker for GitHub Actions workflow files";
+    homepage = "https://github.com/jdx/jactionlint";
+    changelog = "https://github.com/jdx/jactionlint/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ airrnot ];
+    mainProgram = "jactionlint";
+  };
+})
