From: "Claude" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle-review: init at 0.46.1
Date: Sat, 23 May 2026 15:49:37 +0000
Message-ID: <523397.patch.0f7449a33214@nixpkgs.nixlore.dev>
In-Reply-To: <523397@nixpkgs.nixlore.dev>
References: <523397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523397/commits/0f7449a332143c9ab822672ce6627b76cf55037e
X-GitHub-Login: josephschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Real-time TUI code review for AI coding agents. Packaged from
https://github.com/josephschmitt/monocle (named monocle-review here to
avoid collision with the existing monocle package).

https://claude.ai/code/session_01AshLbTav6EcMpSsWL97i8b
---
 pkgs/by-name/mo/monocle-review/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/mo/monocle-review/package.nix

diff --git a/pkgs/by-name/mo/monocle-review/package.nix b/pkgs/by-name/mo/monocle-review/package.nix
new file mode 100644
index 000000000000..3412985967d0
--- /dev/null
+++ b/pkgs/by-name/mo/monocle-review/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "monocle-review";
+  version = "0.46.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "josephschmitt";
+    repo = "monocle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2ye2Y/yrJXebGX++B8ILDhZpsm4NxZ5RRRDI/dzfOpY=";
+  };
+
+  vendorHash = "sha256-oajKuhbP+DRXefoJbrOVoyE1rOdtZaPS4c3u0HUP4Kc=";
+
+  subPackages = [ "cmd/monocle" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Real-time TUI code review for AI coding agents";
+    homepage = "https://github.com/josephschmitt/monocle";
+    changelog = "https://github.com/josephschmitt/monocle/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ josephschmitt ];
+    mainProgram = "monocle";
+  };
+})
