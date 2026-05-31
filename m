From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: init at 0.7.0
Date: Sun, 31 May 2026 20:48:52 +0000
Message-ID: <526500.patch.578c448f455b@nixpkgs.nixlore.dev>
In-Reply-To: <526500@nixpkgs.nixlore.dev>
References: <526500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526500/commits/578c448f455bdb9e513eee61fddd56553dce8c4c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single-host system diagnostics TUI tool

https://github.com/matthart1983/syswatch
---
 pkgs/by-name/sy/syswatch/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sy/syswatch/package.nix

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
new file mode 100644
index 000000000000..f2c88b7f8fc8
--- /dev/null
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "syswatch";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "matthart1983";
+    repo = "syswatch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-93KSbhgobGqd29M+cwEr6b1NhrwKhM+nJbRWG/hnvag=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-BRmkznPCS8BTLxeHAVz4eBsJZoKdDsaPE2VWMiquMac=";
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-V" ];
+
+  meta = {
+    description = "Single-host system diagnostics TUI tool";
+    homepage = "https://github.com/matthart1983/syswatch";
+    changelog = "https://github.com/matthart1983/syswatch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "syswatch";
+  };
+})
