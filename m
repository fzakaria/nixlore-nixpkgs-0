From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins.workspace: init at 0.3.2
Date: Sun, 02 Aug 2026 15:08:15 +0000
Message-ID: <548444.patch.c878d641bb5c@nixpkgs.nixlore.dev>
In-Reply-To: <548444@nixpkgs.nixlore.dev>
References: <548444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548444/commits/c878d641bb5cfb17b7ff47d255e6480492534db4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/workspace.nix      | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/workspace.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix b/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix
new file mode 100644
index 000000000000..bfce93c3da9d
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-workspace";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "vdbulcke";
+    repo = "zellij-workspace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EMUZl5sxdJ/kNMdREpKmXRIxKd13P0Qb/oQ/eNmN3hI=";
+  };
+
+  cargoHash = "sha256-EkPwtJ134yfzVDVXp4uXjzyhFetp6TC10DSePua/g1k=";
+
+  meta = {
+    description = "Zellij plugin for applying layouts to current zellij session";
+    homepage = "https://github.com/vdbulcke/zellij-workspace";
+    changelog = "https://github.com/vdbulcke/zellij-workspace/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilkecan ];
+  };
+})
