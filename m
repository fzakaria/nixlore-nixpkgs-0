From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nprt: init at 1.0.0
Date: Fri, 09 Oct 2026 04:21:12 +0000
Message-ID: <571981.patch.b2b89e5b8c50@nixpkgs.nixlore.dev>
In-Reply-To: <571981@nixpkgs.nixlore.dev>
References: <571981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571981/commits/b2b89e5b8c504a38672dd3a7547f41346a35c319
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/np/nprt/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/np/nprt/package.nix

diff --git a/pkgs/by-name/np/nprt/package.nix b/pkgs/by-name/np/nprt/package.nix
new file mode 100644
index 000000000000..261299085bf8
--- /dev/null
+++ b/pkgs/by-name/np/nprt/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  pandoc,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nprt";
+  version = "1.0.0";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "thatsneat-dev";
+    repo = "nprt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qA3iGRTx00kH7k6SzDQl4y6JyDd50c+9MUS/mWQQ194=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  postBuild = ''
+    pandoc docs/USAGE.md -s -t man -o nprt.1
+  '';
+
+  postInstall = ''
+    installManPage nprt.1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to track which nixpkgs channels contain a given pull request";
+    homepage = "https://github.com/thatsneat-dev/nprt";
+    changelog = "https://github.com/thatsneat-dev/nprt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wini ];
+    mainProgram = "nprt";
+  };
+})
