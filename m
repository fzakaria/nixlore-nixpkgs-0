From: "Luis Ortiz" <70501251+KiryuuLight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lazyrsync: init at 0.1.1
Date: Mon, 27 Jul 2026 20:40:43 +0000
Message-ID: <546429.patch.e2c1995dbf4d@nixpkgs.nixlore.dev>
In-Reply-To: <546429@nixpkgs.nixlore.dev>
References: <546429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546429/commits/e2c1995dbf4dab4e625b24005f8907b955eb1a88
X-GitHub-Login: KiryuuLight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyrsync/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/la/lazyrsync/package.nix

diff --git a/pkgs/by-name/la/lazyrsync/package.nix b/pkgs/by-name/la/lazyrsync/package.nix
new file mode 100644
index 000000000000..1f3f4f636678
--- /dev/null
+++ b/pkgs/by-name/la/lazyrsync/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  rsync,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lazyrsync";
+  version = "0.1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "westpoint-io";
+    repo = "lazyrsync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JBELPmNSaiwxHq9iZHvvrCX/YLSBsOO3OrzXJ0mPrNw=";
+  };
+
+  cargoHash = "sha256-/L6N08TFqwW6yeNFiIUtmz6SxdEuxa6SHMxDoZ4Myl8=";
+
+  nativeCheckInputs = [ rsync ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI for rsync with profiles, dry-run preview and live progress";
+    homepage = "https://lazyrsync.westpoint.io";
+    changelog = "https://github.com/westpoint-io/lazyrsync/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "lazyrsync";
+    maintainers = with lib.maintainers; [ kiryuulight ];
+  };
+})
