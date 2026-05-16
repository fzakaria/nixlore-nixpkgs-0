From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markless: init at 0.9.29
Date: Sat, 16 May 2026 12:14:31 +0000
Message-ID: <520881.patch.52c40dd0cbf1@nixpkgs.nixlore.dev>
In-Reply-To: <520881@nixpkgs.nixlore.dev>
References: <520881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520881/commits/52c40dd0cbf1c873fa1c95f6b5e5d7bc66f99c2c
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markless/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/markless/package.nix

diff --git a/pkgs/by-name/ma/markless/package.nix b/pkgs/by-name/ma/markless/package.nix
new file mode 100644
index 000000000000..4cc46c68a147
--- /dev/null
+++ b/pkgs/by-name/ma/markless/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "markless";
+  version = "0.9.29";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "jvanderberg";
+    repo = "markless";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-orjJ++948WEJ031c5Dcvmfyqw2JMRJRjoBsGU+A+B4w=";
+  };
+
+  cargoHash = "sha256-kMMglmIsc3HkCx24Zir3NtZitwrxYwa7FgLgAZ2/ffo=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Terminal markdown viewer with image support";
+    longDescription = ''
+      Markless is a terminal markdown viewer and editor focused on fast
+      navigation, clear rendering, and sensible defaults for long documents.
+
+      Features include: markdown rendering (headings, lists, tables, block
+      quotes, code blocks, footnotes, task lists), syntax-highlighted code
+      blocks, inline images (Kitty, Sixel, iTerm2, and half-block fallback),
+      Mermaid diagram rendering, LaTeX math via Typst, CSV rendering as
+      tables, binary hex dump, built-in editor mode, directory browse mode,
+      table of contents sidebar, incremental search, file watching for live
+      reload, and auto theme detection.
+    '';
+    homepage = "https://github.com/jvanderberg/markless";
+    changelog = "https://github.com/jvanderberg/markless/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "markless";
+    maintainers = with lib.maintainers; [ fraggerfox ];
+    platforms = lib.platforms.unix;
+  };
+})
