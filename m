From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xleak: init at 0.1.0
Date: Wed, 12 Nov 2025 21:17:56 +0000
Message-ID: <461046.patch.6badb0af3906@nixpkgs.nixlore.dev>
In-Reply-To: <461046@nixpkgs.nixlore.dev>
References: <461046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461046/commits/6badb0af390695d5526ca5574d1fd1c83c3e895b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xleak/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/xl/xleak/package.nix

diff --git a/pkgs/by-name/xl/xleak/package.nix b/pkgs/by-name/xl/xleak/package.nix
new file mode 100644
index 000000000000..d42465873fed
--- /dev/null
+++ b/pkgs/by-name/xl/xleak/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  doxx,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "xleak";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bgreenwell";
+    repo = "xleak";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-n9AFNGr5kRbQr2P/6QFT0KkuiE6KPun1FZjwrq2iQZs=";
+  };
+
+  cargoHash = "sha256-wWN8FSaIndp9piqRHMMYyWp7iynhWQeUfzT8FDYQUyA=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal Excel viewer with an interactive TUI";
+    longDescription = ''
+      Inspired by [`doxx`](${doxx.meta.homepage}), `xleak` brings
+      Excel spreadsheets to your command line with beautiful
+      rendering, powerful export capabilities, and a feature-rich
+      interactive TUI.  Featuring full-text search, formula display,
+      lazy loading for large files, clipboard support, and export to
+      CSV/JSON.
+    '';
+    homepage = "https://github.com/bgreenwell/xleak";
+    changelog = "https://github.com/bgreenwell/xleak/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "xleak";
+  };
+})
