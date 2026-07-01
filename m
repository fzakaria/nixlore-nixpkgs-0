From: "Kaveh Ranjbar" <kaveh@kaveh.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whisper-cli: init at 0.210.1
Date: Wed, 01 Jul 2026 13:43:01 +0000
Message-ID: <537432.patch.d7100b7e8484@nixpkgs.nixlore.dev>
In-Reply-To: <537432@nixpkgs.nixlore.dev>
References: <537432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537432/commits/d7100b7e8484d94460c0ed39ffaa9d8ddc10b6b1
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 maintainers/maintainer-list.nix         |  6 ++++
 pkgs/by-name/wh/whisper-cli/package.nix | 45 +++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/wh/whisper-cli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01c391bc4dc7..a6a391c43acd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14039,6 +14039,12 @@
     githubId = 6544084;
     name = "Kai Harries";
   };
+  kakooch = {
+    email = "kaveh@kaveh.org";
+    github = "kakooch";
+    githubId = 2082821;
+    name = "Kaveh Ranjbar";
+  };
   kalbasit = {
     email = "wael.nasreddine@gmail.com";
     matrix = "@kalbasit:matrix.org";
diff --git a/pkgs/by-name/wh/whisper-cli/package.nix b/pkgs/by-name/wh/whisper-cli/package.nix
new file mode 100644
index 000000000000..7e679c3e8346
--- /dev/null
+++ b/pkgs/by-name/wh/whisper-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "whisper-cli";
+  version = "0.210.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "whisper-sec";
+    repo = "whisper-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W4w8uWkAP91X/XksrLkZImlXRn5/tlegd0U1SZN4ldc=";
+  };
+
+  vendorHash = "sha256-igwMhV0vG+B6BzMWaJS1EkmigJZpKXDpi1Y06wENHn0=";
+
+  subPackages = [ "cmd/whisper" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/whisper-sec/whisper-cli/internal/cli.Version=${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Give your agent a real, routable Whisper IPv6 identity in one command";
+    homepage = "https://whisper.online";
+    changelog = "https://github.com/whisper-sec/whisper-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "whisper";
+    maintainers = with lib.maintainers; [ kakooch ];
+  };
+})
