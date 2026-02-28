From: "caverav" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] objection: init at 1.12.3
Date: Sat, 28 Feb 2026 15:44:36 +0000
Message-ID: <495238.patch.0fa0c1e2b81a@nixpkgs.nixlore.dev>
In-Reply-To: <495238@nixpkgs.nixlore.dev>
References: <495238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495238/commits/0fa0c1e2b81a58d0d70f820ca3c8349a871b92f6
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sensepost/objection/releases/tag/1.12.3
---
 pkgs/by-name/ob/objection/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ob/objection/package.nix

diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
new file mode 100644
index 000000000000..d0efd2e22ffd
--- /dev/null
+++ b/pkgs/by-name/ob/objection/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchPypi,
+  frida-tools,
+  litecli,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "objection";
+  version = "1.12.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Qwkn7LPfW/k3G4yLcuX9I1/3bZQf7tdrWFaRZycjNLQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      click
+      delegator-py
+      flask
+      frida-python
+      packaging
+      prompt-toolkit
+      pygments
+      requests
+      semver
+      setuptools
+      tabulate
+    ]
+    ++ [
+      frida-tools
+      litecli
+    ];
+
+  pythonImportsCheck = [ "objection" ];
+
+  meta = {
+    description = "Instrumented mobile pentest framework";
+    homepage = "https://github.com/sensepost/objection";
+    changelog = "https://github.com/sensepost/objection/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "objection";
+    maintainers = with lib.maintainers; [ caverav ];
+    platforms = python3Packages.frida-python.meta.platforms;
+  };
+})
