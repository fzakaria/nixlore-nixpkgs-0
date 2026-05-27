From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] zellijPlugins.autolock: init at 0.2.2
Date: Wed, 27 May 2026 19:49:37 +0000
Message-ID: <524984.patch.78814b6c20b8@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/78814b6c20b89fa6d34514185350085fb1e0cdfc
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/autolock.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/autolock.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix b/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
new file mode 100644
index 000000000000..f758a8ae52c8
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-autolock";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "fresh2dev";
+    repo = "zellij-autolock";
+    tag = finalAttrs.version;
+    hash = "sha256-uU7wWSdOhRLQN6cG4NvA9yASlvRwB6gggX89B5K9dyQ=";
+  };
+
+  cargoHash = "sha256-ULBQN+EBvyEIdoaLpiMNqoDEQ8Lu0Sc3OeweuKMiIU0=";
+
+  meta = {
+    description = "Autolock Zellij when certain processes open";
+    homepage = "https://github.com/fresh2dev/zellij-autolock";
+    changelog = "https://github.com/fresh2dev/zellij-autolock/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+  };
+})
