From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] zellijPlugins.zellaude: init at 0.5.0
Date: Wed, 27 May 2026 19:49:51 +0000
Message-ID: <524984.patch.5a574eb0a494@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/5a574eb0a4946a385029a8efbc50005b40dd292d
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zellij/plugins/rust/zellaude.nix       | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ze/zellij/plugins/rust/zellaude.nix

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zellaude.nix b/pkgs/by-name/ze/zellij/plugins/rust/zellaude.nix
new file mode 100644
index 000000000000..f12a54bc65a8
--- /dev/null
+++ b/pkgs/by-name/ze/zellij/plugins/rust/zellaude.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkgsBuildBuild,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zellaude";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "ishefi";
+    repo = "zellaude";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jPFiMabR4LHDg6w/1M4PA/w/3VBnrVA6QjwZrMnTwbo=";
+  };
+
+  cargoHash = "sha256-4tplwN0qGUhPZay/U03jgxbWl7sdgNL+H6HxCar7jo0=";
+
+  passthru.runtimeDeps = [ pkgsBuildBuild.jq ];
+
+  meta = {
+    description = "Claude Code-aware status bar plugin for Zellij";
+    homepage = "https://github.com/ishefi/zellaude";
+    license = lib.licenses.mit;
+  };
+})
