From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmd-cli: init at 0.5.1
Date: Tue, 14 Apr 2026 16:21:32 +0000
Message-ID: <510014.patch.39f50be4b66f@nixpkgs.nixlore.dev>
In-Reply-To: <510014@nixpkgs.nixlore.dev>
References: <510014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510014/commits/39f50be4b66f4c9fee48fb5e5870e07b5a100b87
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmd-cli/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ht/htmd-cli/package.nix

diff --git a/pkgs/by-name/ht/htmd-cli/package.nix b/pkgs/by-name/ht/htmd-cli/package.nix
new file mode 100644
index 000000000000..4ccd48b8e141
--- /dev/null
+++ b/pkgs/by-name/ht/htmd-cli/package.nix
@@ -0,0 +1,37 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "htmd-cli";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "letmutex";
+    repo = "htmd-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-csc/uAbxFWYohTspWxAEuPDD9RXbknSa0P4PlM6ioX0=";
+  };
+
+  cargoHash = "sha256-Qt6OIorUwXttHajI5pjGjoAl0sENNCR8B2YHpcgxssE=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "The command line tool for htmd, an HTML to Markdown converter";
+    homepage = "https://github.com/letmutex/htmd-cli";
+    changelog = "https://github.com/letmutex/htmd-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drawbu ];
+    mainProgram = "htmd";
+  };
+})
