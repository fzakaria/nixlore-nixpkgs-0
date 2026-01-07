From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autocast: init at 0.1.0
Date: Wed, 07 Jan 2026 21:22:23 +0000
Message-ID: <477871.patch.87ef00f280a7@nixpkgs.nixlore.dev>
In-Reply-To: <477871@nixpkgs.nixlore.dev>
References: <477871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477871/commits/87ef00f280a755a5d119d77a67ddc14e26454010
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autocast/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/au/autocast/package.nix

diff --git a/pkgs/by-name/au/autocast/package.nix b/pkgs/by-name/au/autocast/package.nix
new file mode 100644
index 000000000000..f40757b09dcd
--- /dev/null
+++ b/pkgs/by-name/au/autocast/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "autocast";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "k9withabone";
+    repo = "autocast";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F8RTXcBe3eqzwR48CcU1DpqRzhMBztGIXJrJsQdjgks=";
+  };
+
+  cargoHash = "sha256-VeOFYaN5HJHTfMjUF4IBT54mxPjfdnZNB8ptUQRfAYk=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Automate terminal demos";
+    homepage = "https://github.com/k9withabone/autocast";
+    changelog = "https://github.com/k9withabone/autocast/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "autocast";
+  };
+})
