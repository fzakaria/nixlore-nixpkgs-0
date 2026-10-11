From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapin: init at 0.1.1
Date: Sun, 11 Oct 2026 09:57:05 +0000
Message-ID: <572755.patch.be822aca3884@nixpkgs.nixlore.dev>
In-Reply-To: <572755@nixpkgs.nixlore.dev>
References: <572755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572755/commits/be822aca388467cf4eeb7c2edeecf73f91c886db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI tool to perform basic LDAP task for security assessments

https://github.com/affolter-engineering/ldapin
---
 pkgs/by-name/ld/ldapin/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ld/ldapin/package.nix

diff --git a/pkgs/by-name/ld/ldapin/package.nix b/pkgs/by-name/ld/ldapin/package.nix
new file mode 100644
index 000000000000..0d4225c944d7
--- /dev/null
+++ b/pkgs/by-name/ld/ldapin/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ldapin";
+  version = "0.1.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "affolter-engineering";
+    repo = "ldapin";
+    tag = finalAttrs.version;
+    hash = "sha256-bo0TY9EVIe2etJKeVJBbhYdS7DEe4XgeClkYq8NGDfA=";
+  };
+
+  cargoHash = "sha256-0wKHutC6ZXPKQT7ucjZSXd6VbrzrzTlXGjI0ll0ZQvU=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to perform basic LDAP task for security assessments";
+    homepage = "https://github.com/affolter-engineering/ldapin";
+    changelog = "https://github.com/affolter-engineering/ldapin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "ldapin";
+  };
+})
