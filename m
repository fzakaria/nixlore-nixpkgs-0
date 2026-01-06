From: "John Rodewald" <jnrodewald99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aztfexport: init at 0.18.0
Date: Tue, 06 Jan 2026 07:33:00 +0000
Message-ID: <477376.patch.debfea145cc0@nixpkgs.nixlore.dev>
In-Reply-To: <477376@nixpkgs.nixlore.dev>
References: <477376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477376/commits/debfea145cc0d2eee4f7711b660927aaf1c6f7dc
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/aztfexport/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/az/aztfexport/package.nix

diff --git a/pkgs/by-name/az/aztfexport/package.nix b/pkgs/by-name/az/aztfexport/package.nix
new file mode 100644
index 000000000000..6527293502d2
--- /dev/null
+++ b/pkgs/by-name/az/aztfexport/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "aztfexport";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "aztfexport";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j6WdQvbxmHOMEfCvnFDxr9ZNOZg0BIOC6u1nw+n3hA0=";
+  };
+
+  vendorHash = "sha256-qb4/sUjtfw/USITTLSuB2fXWR2mAuAcvbawrNA/ilRo=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tool to bring existing Azure resources under Terraform's management";
+    homepage = "https://github.com/Azure/aztfexport";
+    changelog = "https://github.com/Azure/aztfexport/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    maintainers = [ lib.maintainers.john-rodewald ];
+    mainProgram = "aztfexport";
+  };
+})
