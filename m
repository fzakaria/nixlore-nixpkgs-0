From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] zellijPlugins.cb: init at 0.1.0
Date: Wed, 27 May 2026 19:49:39 +0000
Message-ID: <524984.patch.f5024dc78ab3@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/f5024dc78ab327d8d31a5c4ae0520715b52f64c2
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/cb.nix | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/cb.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/cb.nix b/pkgs/by-name/ze/zellij/plugins/rust/cb.nix
new file mode 100644
index 000000000000..5fd41b9ce3de
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/cb.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-cb";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ndavd";
+    repo = "zellij-cb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6TZyC5Ib1FbN2JTcPM1zYnAWb+cQZoWPIW7Sh+VYxiI=";
+  };
+
+  cargoHash = "sha256-F68Cgyu8+HuxdPOzBBhemc16AYpn+3hRR5XU07C02AY=";
+
+  meta = {
+    description = "Customizable compact bar plugin for Zellij";
+    homepage = "https://github.com/ndavd/zellij-cb";
+    changelog = "https://github.com/ndavd/zellij-cb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
