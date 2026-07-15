From: "yesseruser" <yesseruseryt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yesser-todo-server: init at 2.0.1
Date: Wed, 15 Jul 2026 09:54:24 +0000
Message-ID: <542174.patch.2efb9eb46bb7@nixpkgs.nixlore.dev>
In-Reply-To: <542174@nixpkgs.nixlore.dev>
References: <542174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542174/commits/2efb9eb46bb7eab38d739f2d8f30b24603d6bdda
X-GitHub-Login: yesseruser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

README: https://github.com/yesser-studios/yesser-todo-cli#server
Changelog: https://github.com/yesser-studios/yesser-todo-cli/compare/yesser-todo-server-v2.0.0...yesser-todo-server-v2.0.1
---
 .../by-name/ye/yesser-todo-server/package.nix | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ye/yesser-todo-server/package.nix

diff --git a/pkgs/by-name/ye/yesser-todo-server/package.nix b/pkgs/by-name/ye/yesser-todo-server/package.nix
new file mode 100644
index 000000000000..9aa28af8f31f
--- /dev/null
+++ b/pkgs/by-name/ye/yesser-todo-server/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "yesser-todo-server";
+  version = "2.0.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yesser-studios";
+    repo = "yesser-todo-cli";
+    tag = "yesser-todo-server-v${finalAttrs.version}";
+    hash = "sha256-YRuTbVbKXNGkwdImrLfpEBH+ij6dK3n84Bm8fUw057I=";
+  };
+
+  cargoHash = "sha256-/EoB6aRUHNZKJeK/IwwzO8tzbrm5cnUCBHaO1gMv2cE=";
+
+  cargoTestFlags = [
+    "--package"
+    "yesser-todo-server"
+  ];
+  cargoBuildFlags = [
+    "--package"
+    "yesser-todo-server"
+  ];
+
+  meta = {
+    description = "Server for yesser-todo-cli";
+    homepage = "https://github.com/yesser-studios/yesser-todo-cli";
+    changelog = "https://github.com/yesser-studios/yesser-todo-cli/commits/yesser-todo-server-${finalAttrs.version}/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      yesseruser
+    ];
+    mainProgram = "yesser-todo-server";
+  };
+})
