From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] zellijPlugins.ghost: init at 0.7.1
Date: Wed, 27 May 2026 19:49:43 +0000
Message-ID: <524984.patch.ed9fcdc77e2c@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/ed9fcdc77e2c4124786d767e7fa8fd72f6eddbde
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/ghost.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/ghost.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/ghost.nix b/pkgs/by-name/ze/zellij/plugins/rust/ghost.nix
new file mode 100644
index 000000000000..298026da1f9b
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/ghost.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ghost";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "vdbulcke";
+    repo = "ghost";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3VqDzYOhSiA7PhGvNzHw93r0xGHZMd3HN7HbkCiXkxA=";
+  };
+
+  cargoHash = "sha256-YNsZ87NVLNnkX6OyordIaeQvtXbnHfN1kSy5R/FGcGg=";
+
+  meta = {
+    description = "Zellij plugin for spawning floating command terminal pane";
+    homepage = "https://github.com/vdbulcke/ghost";
+    changelog = "https://github.com/vdbulcke/ghost/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+  };
+})
