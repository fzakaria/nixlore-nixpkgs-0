From: "An Mai" <295547583+amaidurova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgfmt: init at 2.3.1
Date: Fri, 09 Oct 2026 15:44:05 +0000
Message-ID: <572165.patch.39a544ee56a1@nixpkgs.nixlore.dev>
In-Reply-To: <572165@nixpkgs.nixlore.dev>
References: <572165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572165/commits/39a544ee56a1eb42b7ec492e2bf17b423a80b621
X-GitHub-Login: amaidurova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the upstream PostgreSQL SQL formatter CLI.

https://github.com/gmr/pgfmt/releases/tag/v2.3.1

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pg/pgfmt/package.nix | 34 +++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgfmt/package.nix

diff --git a/pkgs/by-name/pg/pgfmt/package.nix b/pkgs/by-name/pg/pgfmt/package.nix
new file mode 100644
index 000000000000..5f25dfc33f51
--- /dev/null
+++ b/pkgs/by-name/pg/pgfmt/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "pgfmt";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "gmr";
+    repo = "pgfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JNlIrE+ppT6Vk/t0cy/7Nm+G4s6mHl32QeksR3Ec6CQ=";
+  };
+
+  cargoHash = "sha256-DQH54QOd0BS4uIYA70yV0BNEY3SHyc18qqKr1Jbebe8=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/gmr/pgfmt/releases/tag/${finalAttrs.src.tag}";
+    description = "PostgreSQL SQL formatter";
+    homepage = "https://github.com/gmr/pgfmt";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.amaidurova ];
+    mainProgram = "pgfmt";
+  };
+})
