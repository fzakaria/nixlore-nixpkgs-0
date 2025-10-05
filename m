From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pystack: init at 1.5.1
Date: Sun, 05 Oct 2025 15:25:44 +0000
Message-ID: <448885.patch.a372045ffe97@nixpkgs.nixlore.dev>
In-Reply-To: <448885@nixpkgs.nixlore.dev>
References: <448885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448885/commits/a372045ffe97b6395de25b589f3d3d7feedbc4a4
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pystack/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/py/pystack/package.nix

diff --git a/pkgs/by-name/py/pystack/package.nix b/pkgs/by-name/py/pystack/package.nix
new file mode 100644
index 000000000000..31e32e945da2
--- /dev/null
+++ b/pkgs/by-name/py/pystack/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  elfutils,
+  nix-update-script,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "pystack";
+  version = "1.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bloomberg";
+    repo = "pystack";
+    tag = "v${version}";
+    hash = "sha256-CH15LDj7QegoTNn2GeJlF6C00E89WrKlgaclMMHcLi0=";
+  };
+
+  build-system = with python3Packages; [
+    cython
+    pkgconfig
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [ rich ];
+
+  buildInputs = [ elfutils ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Print the stack trace of a running Python process, or of a Python core dump";
+    homepage = "https://bloomberg.github.io/pystack/";
+    downloadPage = "https://github.com/bloomberg/pystack";
+    changelog = "https://github.com/bloomberg/pystack/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    platforms = lib.platforms.unix;
+    mainProgram = "pystack";
+  };
+}
