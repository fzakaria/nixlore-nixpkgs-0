From: "dmitrii" <novikov_dmitrii@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] datadiff: init at 0.4.1
Date: Tue, 06 Oct 2026 18:14:27 +0000
Message-ID: <570960.patch.1b1910e566b6@nixpkgs.nixlore.dev>
In-Reply-To: <570960@nixpkgs.nixlore.dev>
References: <570960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570960/commits/1b1910e566b636f714728ba2bb0442123b537d18
X-GitHub-Login: dimanovikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/da/datadiff/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/da/datadiff/package.nix

diff --git a/pkgs/by-name/da/datadiff/package.nix b/pkgs/by-name/da/datadiff/package.nix
new file mode 100644
index 000000000000..cc7cf06651a1
--- /dev/null
+++ b/pkgs/by-name/da/datadiff/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "datadiff";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dimanovikov";
+    repo = "datadiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5m+M1mDQ5/1TLZk3mB+zY7Tn0A7iHx775k7hyBy1PGQ=";
+  };
+
+  cargoHash = "sha256-LOLFOX3+9HMn36H/HzeLg/TYlaWqae1drOQHgzYghMs=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semantic diff for JSON, YAML, CSV, TOML and XML that plugs into git diff";
+    homepage = "https://github.com/dimanovikov/datadiff";
+    changelog = "https://github.com/dimanovikov/datadiff/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ dimanovikov ];
+    mainProgram = "datadiff";
+  };
+})
