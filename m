From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] zellijPlugins.choose-tree: init at 0.4.2
Date: Wed, 27 May 2026 19:49:40 +0000
Message-ID: <524984.patch.33d7bc3c1ef4@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/33d7bc3c1ef4fda7942f22a3170cff683edc6e0a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/choose-tree.nix    | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/choose-tree.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/choose-tree.nix b/pkgs/by-name/ze/zellij/plugins/rust/choose-tree.nix
new file mode 100644
index 000000000000..81a796085adb
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/choose-tree.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-choose-tree";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "laperlej";
+    repo = "zellij-choose-tree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g6R+LfSN7IgRPWr7sf3mLIn6c2xP/oaFO/MsxX7oB0s=";
+  };
+
+  cargoHash = "sha256-CPw+9dnlJi/5CFZNlYu3DTHvku5p8dAYh48awQ20ncs=";
+
+  meta = {
+    description = "Quickly switch between sessions";
+    homepage = "https://github.com/laperlej/zellij-choose-tree";
+    changelog = "https://github.com/laperlej/zellij-choose-tree/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
