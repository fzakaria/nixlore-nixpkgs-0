From: "Adam Koszek" <adam@koszek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciidraw: init at 0.5.0
Date: Sat, 05 Dec 2026 01:48:52 +0000
Message-ID: <597755.patch.c10eac96e8c1@nixpkgs.nixlore.dev>
In-Reply-To: <597755@nixpkgs.nixlore.dev>
References: <597755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597755/commits/c10eac96e8c19f67ae6d9c33a6adf67588ada5e6
X-GitHub-Login: wkoszek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/as/asciidraw/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/as/asciidraw/package.nix

diff --git a/pkgs/by-name/as/asciidraw/package.nix b/pkgs/by-name/as/asciidraw/package.nix
new file mode 100644
index 000000000000..c4a61dc0bf52
--- /dev/null
+++ b/pkgs/by-name/as/asciidraw/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "asciidraw";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "wkoszek";
+    repo = "asciidraw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vPoeac+TlYxA7A068jQKOJWJkUFS2eO57auMj7TuqrY=";
+  };
+
+  vendorHash = "sha256-1aPEDdlP4kNQYmLF0GUll4q7dNPOYCcuhYnYVofLDrg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage asciidraw.1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Terminal drawing tool for boxes, arrows, tables and mockups, saved as plain text";
+    homepage = "https://github.com/wkoszek/asciidraw";
+    changelog = "https://github.com/wkoszek/asciidraw/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ wkoszek ];
+    mainProgram = "asciidraw";
+  };
+})
