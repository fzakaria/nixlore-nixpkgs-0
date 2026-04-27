From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghdump: init at 0.1.1
Date: Mon, 27 Apr 2026 17:01:22 +0000
Message-ID: <514104.patch.508cea6eddfd@nixpkgs.nixlore.dev>
In-Reply-To: <514104@nixpkgs.nixlore.dev>
References: <514104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514104/commits/508cea6eddfd2929b62583ce948cea3080acd642
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghdump/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghdump/package.nix

diff --git a/pkgs/by-name/gh/ghdump/package.nix b/pkgs/by-name/gh/ghdump/package.nix
new file mode 100644
index 000000000000..6c71627ef58d
--- /dev/null
+++ b/pkgs/by-name/gh/ghdump/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ghdump";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "drupol";
+    repo = "ghdump";
+    tag = finalAttrs.version;
+    hash = "sha256-ozOWbncNN+Jq9jJpbHvjrIIsx5+R/hzBqQvqfoxH5ZA=";
+  };
+
+  cargoHash = "sha256-G24vq74B8NyRq++FlyvR946MWKE0x1n1phTfxFSF8Gs=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/drupol/ghdump/releases/tag/${finalAttrs.version}";
+    description = "Export GitHub issues, pull requests, and discussions through customizable templates";
+    homepage = "https://github.com/drupol/ghdump";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "ghdump";
+  };
+})
