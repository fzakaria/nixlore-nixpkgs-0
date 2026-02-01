From: "Mohamed Hisham Abdelzaher" <mohamed.hisham.abdelzaher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dclint: init at 3.1.0
Date: Sun, 01 Feb 2026 18:49:30 +0000
Message-ID: <485992.patch.07fa9848b501@nixpkgs.nixlore.dev>
In-Reply-To: <485992@nixpkgs.nixlore.dev>
References: <485992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485992/commits/07fa9848b501b89652f1a6581d5e4df96ca5ad2f
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dclint/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/dc/dclint/package.nix

diff --git a/pkgs/by-name/dc/dclint/package.nix b/pkgs/by-name/dc/dclint/package.nix
new file mode 100644
index 000000000000..ad85dde00fbf
--- /dev/null
+++ b/pkgs/by-name/dc/dclint/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "dclint";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "zavoloklom";
+    repo = "docker-compose-linter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bHu6EtMeMFrhR0oZYGCG/fd26FGO1JlBMDU8kd2xio4=";
+  };
+
+  npmDepsHash = "sha256-N9UiemBlFz88EAdbTazz29YQQGxG3ZYX1tRxhQkEMsE=";
+
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "A command-line tool for validating and enforcing best practices in Docker Compose files";
+    longDescription = ''
+      Docker Compose Linter (DCLint) is a utility designed to analyze,
+      validate and fix Docker Compose files. It helps identify errors,
+      style violations, and potential issues, ensuring your configurations are robust,
+      maintainable, and free from common pitfalls.
+    '';
+    homepage = "https://github.com/zavoloklom/docker-compose-linter";
+    changelog = "https://github.com/zavoloklom/docker-compose-linter/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/zavoloklom/docker-compose-linter/releases";
+    license = lib.licenses.mit;
+    mainProgram = "dclint";
+    maintainers = with lib.maintainers; [ MH0386 ];
+  };
+})
