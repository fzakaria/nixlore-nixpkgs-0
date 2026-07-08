From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syntax-highlight: init at 2.1.30
Date: Wed, 08 Jul 2026 12:41:26 +0000
Message-ID: <539591.patch.63b0a2ce52ec@nixpkgs.nixlore.dev>
In-Reply-To: <539591@nixpkgs.nixlore.dev>
References: <539591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539591/commits/63b0a2ce52ec2637d8362b5553bc09cf8f131d26
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syntax-highlight/package.nix | 46 ++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sy/syntax-highlight/package.nix

diff --git a/pkgs/by-name/sy/syntax-highlight/package.nix b/pkgs/by-name/sy/syntax-highlight/package.nix
new file mode 100644
index 000000000000..1a552f7d6d46
--- /dev/null
+++ b/pkgs/by-name/sy/syntax-highlight/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "syntax-highlight";
+  version = "2.1.30";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/sbarex/SourceCodeSyntaxHighlight/releases/download/${finalAttrs.version}/Syntax.Highlight.zip";
+    hash = "sha256-URjobIBo43xtc2S6Ppr88lzeTo5KdbhF2T5weUjaxsA=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R "Syntax Highlight.app" "$out/Applications/"
+
+    ln -s \
+      "$out/Applications/Syntax Highlight.app/Contents/Resources/syntax_highlight_cli" \
+      "$out/bin/syntax_highlight_cli"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Quick Look extension for syntax-highlighted source file previews on macOS";
+    homepage = "https://github.com/sbarex/SourceCodeSyntaxHighlight";
+    changelog = "https://github.com/sbarex/SourceCodeSyntaxHighlight/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kinnrai ];
+    mainProgram = "syntax_highlight_cli";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
