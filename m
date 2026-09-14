From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcwarden: init at 0.18.1
Date: Mon, 14 Sep 2026 10:53:18 +0000
Message-ID: <563170.patch.df04dffedbc9@nixpkgs.nixlore.dev>
In-Reply-To: <563170@nixpkgs.nixlore.dev>
References: <563170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563170/commits/df04dffedbc9632f39f175bb28f2bc06c2d19a45
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iteratec/kcwarden

Assisted-by: nix-init
---
 pkgs/by-name/kc/kcwarden/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/kc/kcwarden/package.nix

diff --git a/pkgs/by-name/kc/kcwarden/package.nix b/pkgs/by-name/kc/kcwarden/package.nix
new file mode 100644
index 000000000000..225a0a38ad4f
--- /dev/null
+++ b/pkgs/by-name/kc/kcwarden/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "kcwarden";
+  version = "0.18.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "iteratec";
+    repo = "kcwarden";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tQ3bc8IuVY/39xwWbXvUyMniTZlfe0A7hkam4Tg90p8=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+    python3Packages.uv-dynamic-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    pyyaml
+    requests
+    rich
+  ];
+
+  pythonImportsCheck = [
+    "kcwarden"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automatically audit your Keycloak configuration for security issues";
+    downloadPage = "https://github.com/iteratec/kcwarden";
+    homepage = "https://iteratec.github.io/kcwarden/";
+    changelog = "https://github.com/iteratec/kcwarden/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "kcwarden";
+  };
+})
