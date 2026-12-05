From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freehand: init at 0.1.2
Date: Sat, 05 Dec 2026 20:42:41 +0000
Message-ID: <598095.patch.147f7760c517@nixpkgs.nixlore.dev>
In-Reply-To: <598095@nixpkgs.nixlore.dev>
References: <598095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598095/commits/147f7760c517b67fafaf644e659e3e07359a062b
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freehand/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fr/freehand/package.nix

diff --git a/pkgs/by-name/fr/freehand/package.nix b/pkgs/by-name/fr/freehand/package.nix
new file mode 100644
index 000000000000..d9d7f82e835b
--- /dev/null
+++ b/pkgs/by-name/fr/freehand/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "freehand";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "FreeHand";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BxcvLk2qGXoet5gYE9Y9bIMOoUaU83xaHAmJEfzDD/o=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    (anthropic.overrideAttrs (prev: {
+      version = "1.17.0";
+      src = fetchFromGitHub {
+        owner = "anthropics";
+        repo = "anthropic-sdk-python";
+        tag = "v1.17.0";
+        hash = "sha256-A4MOxZKCsc9LFiVDH1pL6ejDchOopJ4jHQiZQAwfbVU=";
+      };
+      disabledTests =
+        prev.disabledTests
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # error while attempting to bind on address ('127.0.0.1', 0): [errno 1] operation not permitted
+          "test_async_dropped_stream"
+        ];
+    }))
+    prompt-toolkit
+    rich
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Agent harness that leaves the decisions to the model";
+    mainProgram = "freehand";
+    homepage = "https://microsoft.github.io/FreeHand/";
+    changelog = "https://github.com/microsoft/FreeHand/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ EpicEric ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
