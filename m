From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] zellijPlugins.bookmarks: init at 0.6.0
Date: Wed, 27 May 2026 19:49:38 +0000
Message-ID: <524984.patch.505806fded0b@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/505806fded0b470de69cc25de477b27febaaae5b
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/bookmarks.nix      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/bookmarks.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/bookmarks.nix b/pkgs/by-name/ze/zellij/plugins/rust/bookmarks.nix
new file mode 100644
index 000000000000..6d17db809844
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/bookmarks.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-bookmarks";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "yaroslavborbat";
+    repo = "zellij-bookmarks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QTQsZsNupWkua0oO2FqicHrK7utavZ+fRCR8dIDBYyU=";
+  };
+
+  cargoHash = "sha256-htBt3HQo8P76WludBmBxt/5wKbiGnmCJnJkFoUoMzZ0=";
+
+  meta = {
+    description = "Create, manage, and quickly insert command bookmarks into the terminal";
+    homepage = "https://github.com/yaroslavborbat/zellij-bookmarks";
+    changelog = "https://github.com/yaroslavborbat/zellij-bookmarks/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
