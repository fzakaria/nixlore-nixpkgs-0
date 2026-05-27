From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] zellijPlugins.vertical-tabs: init at 0.1.0
Date: Wed, 27 May 2026 19:49:50 +0000
Message-ID: <524984.patch.b86b3696ef24@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/b86b3696ef2455c555207960e3519186051e92eb
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/vertical-tabs.nix  | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/vertical-tabs.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/vertical-tabs.nix b/pkgs/by-name/ze/zellij/plugins/rust/vertical-tabs.nix
new file mode 100644
index 000000000000..4a27afed2224
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/vertical-tabs.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-vertical-tabs";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "cfal";
+    repo = "zellij-vertical-tabs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0+Ye7IUtGjOqCtzCkZZgwUkYaFFX+74HBZwtRdY4sH4=";
+  };
+
+  cargoHash = "sha256-m9so6yv9lHBjAJGM4u+S+Tzh06aCAjN+Db2caV+1QA4=";
+
+  meta = {
+    description = "Display tabs vertically on the left or right side of the screen";
+    homepage = "https://github.com/cfal/zellij-vertical-tabs";
+    license = lib.licenses.mit;
+  };
+})
