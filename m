From: "Florentin Eckl" <ecklf@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: init at 0.20.14
Date: Tue, 17 Mar 2026 13:07:01 +0000
Message-ID: <500722.patch.2ef0577ab21e@nixpkgs.nixlore.dev>
In-Reply-To: <500722@nixpkgs.nixlore.dev>
References: <500722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500722/commits/2ef0577ab21e4264a191565201a23c6a3b11c231
X-GitHub-Login: ecklf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 47 +++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ag/agent-browser/package.nix

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
new file mode 100644
index 000000000000..b3e2671f127f
--- /dev/null
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "agent-browser";
+  version = "0.20.14";
+
+  src = fetchFromGitHub {
+    owner = "vercel-labs";
+    repo = "agent-browser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G6tLoTAtIW1x5Wrflf1E4kdhhZw1PaIZiw+gVvbj79A=";
+  };
+
+  cargoRoot = "cli";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-Oq1EoTrH3arvnsa69RP5TZ3pF9bWG6pgU3GWh3CyoY0=";
+
+  # Tests require a running Chrome browser which isn't available in the sandbox
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Headless browser automation CLI for AI agents";
+    homepage = "https://github.com/vercel-labs/agent-browser";
+    changelog = "https://github.com/vercel-labs/agent-browser/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ecklf ];
+    mainProgram = "agent-browser";
+    platforms = lib.platforms.unix;
+  };
+})
