From: "Nuno David" <ndavidq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zellijPlugins.cb: init at 0.2.0
Date: Wed, 22 Jul 2026 09:21:39 +0000
Message-ID: <544485.patch.3a03d1b84cf6@nixpkgs.nixlore.dev>
In-Reply-To: <544485@nixpkgs.nixlore.dev>
References: <544485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544485/commits/3a03d1b84cf6affdb53e4aafa6fdfc1c55faa110
X-GitHub-Login: ndavd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/cb.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/cb.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/cb.nix b/pkgs/by-name/ze/zellij/plugins/rust/cb.nix
new file mode 100644
index 000000000000..b0a05441d3f4
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/cb.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-cb";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ndavd";
+    repo = "zellij-cb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wXUwtjMsSbReU6YFZkk3CUYKetvicEQChBOa8cDBzN4=";
+  };
+
+  cargoHash = "sha256-IUYl5lclnlfO9ftFF0KDqAle9afHzhBcl6GWOIUHRWA=";
+
+  meta = {
+    description = "Customizable compact bar plugin for Zellij";
+    homepage = "https://github.com/ndavd/zellij-cb";
+    changelog = "https://github.com/ndavd/zellij-cb/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ndavd ];
+  };
+})
