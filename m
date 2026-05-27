From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] zellijPlugins.sessionizer: init at 0.5.0
Date: Wed, 27 May 2026 19:49:48 +0000
Message-ID: <524984.patch.ba6794f2ddfe@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/ba6794f2ddfe8535e6a8a6eaec02b715c0f17200
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/sessionizer.nix    | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/sessionizer.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/sessionizer.nix b/pkgs/by-name/ze/zellij/plugins/rust/sessionizer.nix
new file mode 100644
index 000000000000..19f59fe872ef
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/sessionizer.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellij-sessionizer";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "laperlej";
+    repo = "zellij-sessionizer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uCUoafvtDY62eqUH9d9HEAAqQ0/q6glivcYQyYx5T5w=";
+  };
+
+  cargoHash = "sha256-txSzHKGeAScRFwx1RzlNT0oscEw+5hLcCpb3N5ke4yo=";
+
+  meta = {
+    description = "Fuzzy-find your projects (port of tmux-sessionizer)";
+    homepage = "https://github.com/laperlej/zellij-sessionizer";
+    changelog = "https://github.com/laperlej/zellij-sessionizer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+  };
+})
