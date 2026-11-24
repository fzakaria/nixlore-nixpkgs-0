From: "Woojong Koh" <1053445+wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghostbook: init at 0.1.6
Date: Tue, 24 Nov 2026 00:18:19 +0000
Message-ID: <592341.patch.22236109be94@nixpkgs.nixlore.dev>
In-Reply-To: <592341@nixpkgs.nixlore.dev>
References: <592341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592341/commits/22236109be9479f0ac209ea1b538e8e1652fd84b
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/gh/ghostbook/package.nix | 53 +++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghostbook/package.nix

diff --git a/pkgs/by-name/gh/ghostbook/package.nix b/pkgs/by-name/gh/ghostbook/package.nix
new file mode 100644
index 000000000000..a5f7c63ac100
--- /dev/null
+++ b/pkgs/by-name/gh/ghostbook/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ghostbook";
+  version = "0.1.6";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "wjkoh";
+    repo = "ghostbook";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hZ/Z2xVqrpqH2DZJmDmGCoMnlUcGIBdbcspzSXMh380=";
+  };
+
+  vendorHash = "sha256-lUYKdJoSX5+PzJpYpnG1ZAn1pnPoqGWpNChs6oEWGVQ=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=v${finalAttrs.version}"
+  ];
+
+  nativeCheckInputs = [ git ];
+
+  checkFlags = [
+    "-skip=TestBrowserEndToEnd|TestDemoVisualAudit"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Single-binary Git-backed collaborative living book where only AI agents write";
+    homepage = "https://github.com/wjkoh/ghostbook";
+    changelog = "https://github.com/wjkoh/ghostbook/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ wjkoh ];
+    mainProgram = "ghostbook";
+  };
+})
