From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acdi: init at 0.5.2
Date: Fri, 14 Aug 2026 12:37:50 +0000
Message-ID: <552637.patch.9c24b9676250@nixpkgs.nixlore.dev>
In-Reply-To: <552637@nixpkgs.nixlore.dev>
References: <552637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552637/commits/9c24b9676250c1e3216f40c9f9212ab743b23d19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automated Cryptography Discovery & Inventory Scanner

https://github.com/vral-parmar/acdi
---
 pkgs/by-name/ac/acdi/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ac/acdi/package.nix

diff --git a/pkgs/by-name/ac/acdi/package.nix b/pkgs/by-name/ac/acdi/package.nix
new file mode 100644
index 000000000000..d7e5d5e68973
--- /dev/null
+++ b/pkgs/by-name/ac/acdi/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "acdi";
+  version = "0.5.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vral-parmar";
+    repo = "acdi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IYFsUi+MF6fjzSS+2Muoh08lD6tCMxz9wjubX7Inlbk=";
+  };
+
+  cargoHash = "sha256-J9raJea/7jjVdYn/8WvjkPDXzOs5jzPyyAWEsqr2BhM=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Automated Cryptography Discovery & Inventory Scanner";
+    homepage = "https://github.com/vral-parmar/acdi";
+    changelog = "https://github.com/vral-parmar/acdi/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "acdi";
+  };
+})
