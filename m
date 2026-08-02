From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zellijPlugins.autolock: init at 0.2.2
Date: Sun, 02 Aug 2026 14:53:49 +0000
Message-ID: <548437.patch.1f6101c45326@nixpkgs.nixlore.dev>
In-Reply-To: <548437@nixpkgs.nixlore.dev>
References: <548437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548437/commits/1f6101c4532668c52d1ad969aa3e08011ac76bf1
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/autolock.nix       | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/autolock.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix b/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
new file mode 100644
index 000000000000..00c8153dcf02
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/autolock.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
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
+    changelog = "https://github.com/fresh2dev/zellij-autolock/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilkecan ];
+  };
+})
