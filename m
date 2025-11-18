From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose-linter: init at 3.1.0
Date: Tue, 18 Nov 2025 15:07:12 +0000
Message-ID: <462914.patch.572de6199ea7@nixpkgs.nixlore.dev>
In-Reply-To: <462914@nixpkgs.nixlore.dev>
References: <462914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462914/commits/572de6199ea72b2487c2e4782e48530e1cd8f3c8
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docker-compose-linter/package.nix      | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-compose-linter/package.nix

diff --git a/pkgs/by-name/do/docker-compose-linter/package.nix b/pkgs/by-name/do/docker-compose-linter/package.nix
new file mode 100644
index 000000000000..24ee0c04e496
--- /dev/null
+++ b/pkgs/by-name/do/docker-compose-linter/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "docker-compose-linter";
+  version = "3.1.0";
+
+  src = fetchFromGitHub {
+    owner = "zavoloklom";
+    repo = "docker-compose-linter";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-bHu6EtMeMFrhR0oZYGCG/fd26FGO1JlBMDU8kd2xio4=";
+  };
+
+  npmDepsHash = "sha256-N9UiemBlFz88EAdbTazz29YQQGxG3ZYX1tRxhQkEMsE=";
+
+  nativeBuildInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line tool for validating and enforcing best practices in Docker Compose files";
+    homepage = "https://github.com/zavoloklom/docker-compose-linter";
+    changelog = "https://github.com/zavoloklom/docker-compose-linter/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    platforms = lib.platforms.all;
+    mainProgram = "dclint";
+  };
+})
