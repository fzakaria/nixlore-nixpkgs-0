From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] zellijPlugins.multitask: init at 0.44.3
Date: Wed, 27 May 2026 19:49:46 +0000
Message-ID: <524984.patch.0594333bedf8@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/0594333bedf8ab84ab2df5d767bf7c8f276fceb0
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/multitask.nix      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/multitask.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/multitask.nix b/pkgs/by-name/ze/zellij/plugins/rust/multitask.nix
new file mode 100644
index 000000000000..49a37da7e77b
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/multitask.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "multitask";
+  version = "0.44.3";
+
+  src = fetchFromGitHub {
+    owner = "leakec";
+    repo = "multitask";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dtAGjF7EwtVL+IUF55ePsRhYfjfe+sXB+vpMhQFWPfA=";
+  };
+
+  cargoHash = "sha256-L3Vx+3YUDOpL65wlHRNAuhBsGfDfnhEPbTlKTQEXXtw=";
+
+  meta = {
+    description = "Mini-CI as a Zellij plugin";
+    homepage = "https://github.com/leakec/multitask";
+    changelog = "https://github.com/leakec/multitask/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
