From: "harehare" <harehare1110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mq: init at 0.7.0
Date: Sun, 26 Jul 2026 07:04:35 +0000
Message-ID: <545864.patch.27b6c0fdfb70@nixpkgs.nixlore.dev>
In-Reply-To: <545864@nixpkgs.nixlore.dev>
References: <545864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545864/commits/27b6c0fdfb7019dcf98a6ea4b11f8ffbe38088a4
X-GitHub-Login: harehare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jq-like command-line tool for querying, filtering and transforming
Markdown documents.

https://github.com/harehare/mq

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/mq/mq/package.nix | 51 ++++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/mq/mq/package.nix

diff --git a/pkgs/by-name/mq/mq/package.nix b/pkgs/by-name/mq/mq/package.nix
new file mode 100644
index 000000000000..f9e1f62694a0
--- /dev/null
+++ b/pkgs/by-name/mq/mq/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mq";
+  version = "0.7.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "harehare";
+    repo = "mq";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-33MTLqMxxnOtqiBNqov9H91oK11OAqusAXMAuM4u7vQ=";
+  };
+
+  cargoHash = "sha256-fxKi1X0lzv+TLSH/HerUn9tOov0++ug8KeSUGhTord4=";
+
+  cargoBuildFlags = [
+    "--package"
+    "mq-run"
+    "--bin"
+    "mq"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "mq-run"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "jq-like command-line tool for markdown processing";
+    longDescription = ''
+      mq is a command-line tool that processes Markdown using a syntax
+      similar to jq. It allows you to easily slice, filter, map, and
+      transform Markdown documents.
+    '';
+    homepage = "https://mqlang.org";
+    changelog = "https://github.com/harehare/mq/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ harehare ];
+    mainProgram = "mq";
+  };
+})
