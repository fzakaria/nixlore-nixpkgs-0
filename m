From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerbero: init at 0.0.22
Date: Tue, 18 Aug 2026 23:40:52 +0000
Message-ID: <554113.patch.c5bf720f6c80@nixpkgs.nixlore.dev>
In-Reply-To: <554113@nixpkgs.nixlore.dev>
References: <554113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554113/commits/c5bf720f6c80851e08530cfeb6cea37ac13aac6a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kerberos protocol attacker

https://gitlab.com/Zer1t0/cerbero
---
 pkgs/by-name/ce/cerbero/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ce/cerbero/package.nix

diff --git a/pkgs/by-name/ce/cerbero/package.nix b/pkgs/by-name/ce/cerbero/package.nix
new file mode 100644
index 000000000000..51e4e185d7ee
--- /dev/null
+++ b/pkgs/by-name/ce/cerbero/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitLab,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cerbero";
+  version = "0.0.22";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "Zer1t0";
+    repo = "cerbero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S0XqULcBUAVbt1qVM7QYaVei+6jrFIZxdYSBnQjs3dc=";
+  };
+
+  cargoHash = "sha256-K9m7zSn3Fd8vfqC7ahxv0+rXUQ9G6eQ7Kfy43Uj4hOk=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kerberos protocol attacker";
+    homepage = "https://gitlab.com/Zer1t0/cerbero";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "cerbero";
+  };
+})
