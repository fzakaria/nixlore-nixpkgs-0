From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thumper: init at 0.2.1
Date: Fri, 19 Dec 2025 09:09:23 +0000
Message-ID: <472319.patch.3b9033a12a08@nixpkgs.nixlore.dev>
In-Reply-To: <472319@nixpkgs.nixlore.dev>
References: <472319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472319/commits/3b9033a12a084d213d58c05bf5639bc013800f5b
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thumper/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/th/thumper/package.nix

diff --git a/pkgs/by-name/th/thumper/package.nix b/pkgs/by-name/th/thumper/package.nix
new file mode 100644
index 000000000000..252c49388054
--- /dev/null
+++ b/pkgs/by-name/th/thumper/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "thumper";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "kaaveland";
+    repo = "thumper";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-+W4dBtvqCobxeFa+Zux1/dYVQoO17SscYR8FoAS7KLM=";
+  };
+
+  cargoHash = "sha256-m8B0+w0BddK8wQgaFfVUUPYdSDvqfs++A0a0WTIF5Qo=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Tool to sync files from a local folder into a folder in a BunnyCDN Storage Zone";
+    homepage = "https://github.com/kaaveland/thumper";
+    changelog = "https://github.com/kaaveland/thumper/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ stv0g ];
+    platforms = lib.platforms.all;
+    mainProgram = "thumper";
+  };
+})
