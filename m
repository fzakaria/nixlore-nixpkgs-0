From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] getsploit: init at 3.0.1
Date: Fri, 21 Aug 2026 19:31:43 +0000
Message-ID: <555175.patch.55b7e7524c1c@nixpkgs.nixlore.dev>
In-Reply-To: <555175@nixpkgs.nixlore.dev>
References: <555175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555175/commits/55b7e7524c1ce81fde76a3c63b952bd27b94dbd3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search and download public exploits from the Vulners database

https://github.com/vulnersCom/getsploit
---
 pkgs/by-name/ge/getsploit/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ge/getsploit/package.nix

diff --git a/pkgs/by-name/ge/getsploit/package.nix b/pkgs/by-name/ge/getsploit/package.nix
new file mode 100644
index 000000000000..ed0d86306dce
--- /dev/null
+++ b/pkgs/by-name/ge/getsploit/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "getsploit";
+  version = "3.0.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vulnersCom";
+    repo = "getsploit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7rmSy5byVFYa8SPmdzS+eux6IPEgxKp3VOXOQGgCRjU=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.11.29,<0.12" "uv_build"
+  '';
+
+  pythonRelaxDeps = [ "rich" ];
+
+  build-system = with python3Packages; [ uv-build ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  dependencies = with python3Packages; [
+    click
+    detect-secrets
+    rich
+    vulners
+  ];
+
+  doInstallCheck = true;
+
+  pythonImportsCheck = [ "getsploit" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Search and download public exploits from the Vulners database";
+    homepage = "https://github.com/vulnersCom/getsploit";
+    changelog = "https://github.com/vulnersCom/getsploit/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "getsploit";
+  };
+})
