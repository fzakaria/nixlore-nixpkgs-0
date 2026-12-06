From: "wardxela" <wardxela@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] zellijPlugins.room: init at 1.2.1
Date: Sun, 06 Dec 2026 17:28:11 +0000
Message-ID: <598381.patch.9a880b38c72e@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/9a880b38c72e6e3fbf2fe65ebf62fc70e5435be5
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/room.nix | 27 ++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/room.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/room.nix b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
new file mode 100644
index 000000000000..8705d1423e99
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-room";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "rvcas";
+    repo = "room";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KHCt4U0uqK/qkTGq2/Jf5bqBBhVDqAgFh80RPpU/KY0=";
+  };
+
+  cargoHash = "sha256-CtaMzE72YV/DPPhjxL6LCvA03J8MneSOnMdy4mkyXvE=";
+
+  meta = {
+    description = "Quickly search and switch between tabs";
+    homepage = "https://github.com/rvcas/room";
+    changelog = "https://github.com/rvcas/room/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rwxae ];
+  };
+})
