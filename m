From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] zellijPlugins.datetime: init at 0.21.0
Date: Wed, 27 May 2026 19:49:41 +0000
Message-ID: <524984.patch.da454cb10f60@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/da454cb10f60ae38bd9c8d8d1b997aba7eab41e5
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/datetime.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/datetime.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/datetime.nix b/pkgs/by-name/ze/zellij/plugins/rust/datetime.nix
new file mode 100644
index 000000000000..d9fe6ef855cd
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/datetime.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-datetime";
+  version = "0.21.0";
+
+  src = fetchFromGitHub {
+    owner = "h1romas4";
+    repo = "zellij-datetime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hMkzhP+4r6PLeJBOr6AZlvC+qn2HOiwQYdakOr8bkHE=";
+  };
+
+  cargoHash = "sha256-ZakKWSS/lUXafLJtVwQfOMAOyqs45n9xe+V7Bp4e/Qg=";
+
+  meta = {
+    description = "Add a date and time pane to Zellij";
+    homepage = "https://github.com/h1romas4/zellij-datetime";
+    changelog = "https://github.com/h1romas4/zellij-datetime/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
