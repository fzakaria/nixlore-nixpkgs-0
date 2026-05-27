From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] zellijPlugins.room: init at 1.2.1
Date: Wed, 27 May 2026 19:49:47 +0000
Message-ID: <524984.patch.8e7ec396e711@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/8e7ec396e711eade3b9a0fa75104a6e1982c58a5
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/room.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/room.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/room.nix b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
new file mode 100644
index 000000000000..34817ae16ae1
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "room";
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
+    description = "Quickly searching and switching tabs";
+    homepage = "https://github.com/rvcas/room";
+    changelog = "https://github.com/rvcas/room/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
