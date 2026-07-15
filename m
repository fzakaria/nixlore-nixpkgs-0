From: "yesseruser" <yesseruseryt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yesser-todo-cli: init at 1.4.0
Date: Wed, 15 Jul 2026 09:54:23 +0000
Message-ID: <542174.patch.c71236cda8d2@nixpkgs.nixlore.dev>
In-Reply-To: <542174@nixpkgs.nixlore.dev>
References: <542174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542174/commits/c71236cda8d2b047908247b1be3b0d961525c773
X-GitHub-Login: yesseruser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repo: https://github.com/yesser-studios/yesser-todo-cli
Changelog: https://github.com/yesser-studios/yesser-todo-cli/releases/tag/yesser-todo-cli-v1.4.0
---
 pkgs/by-name/ye/yesser-todo-cli/package.nix | 45 +++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ye/yesser-todo-cli/package.nix

diff --git a/pkgs/by-name/ye/yesser-todo-cli/package.nix b/pkgs/by-name/ye/yesser-todo-cli/package.nix
new file mode 100644
index 000000000000..a059c0b45e4b
--- /dev/null
+++ b/pkgs/by-name/ye/yesser-todo-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yesser-todo-cli";
+  version = "1.4.0";
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  src = fetchFromGitHub {
+    owner = "yesser-studios";
+    repo = "yesser-todo-cli";
+    tag = "yesser-todo-cli-v${finalAttrs.version}";
+    hash = "sha256-e1Zstezojdk9FibY0kH58+LybdNrjIfp3gfIqWkAlK0=";
+  };
+
+  cargoHash = "sha256-4pA9oilXItjU8Wmwwd5lV+dXKMOt9RywGxpqGu3G4OU=";
+
+  cargoTestFlags = [
+    "--package"
+    "yesser-todo-cli"
+  ];
+  cargoBuildFlags = [
+    "--package"
+    "yesser-todo-cli"
+  ];
+
+  meta = {
+    description = "CLI app for managing your tasks";
+    homepage = "https://github.com/yesser-studios/yesser-todo-cli";
+    changelog = "https://github.com/yesser-studios/yesser-todo-cli/releases/tag/yesser-todo-cli-v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      yesseruser
+    ];
+    mainProgram = "todo";
+  };
+})
