From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlmarkdown: init at 1.5.2
Date: Fri, 10 Jul 2026 08:09:53 +0000
Message-ID: <540241.patch.995e5e5bde9b@nixpkgs.nixlore.dev>
In-Reply-To: <540241@nixpkgs.nixlore.dev>
References: <540241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540241/commits/995e5e5bde9b1bfcfdd177a0e70a90e3d1838a39
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlmarkdown/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ql/qlmarkdown/package.nix

diff --git a/pkgs/by-name/ql/qlmarkdown/package.nix b/pkgs/by-name/ql/qlmarkdown/package.nix
new file mode 100644
index 000000000000..845a0e81a651
--- /dev/null
+++ b/pkgs/by-name/ql/qlmarkdown/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "qlmarkdown";
+  version = "1.5.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/sbarex/QLMarkdown/releases/download/${finalAttrs.version}/QLMarkdown.zip";
+    hash = "sha256-duQwlY87yWKn5RXEaPqZz8oICIsHid8m1i5V7+5bIf4=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R "QLMarkdown.app" "$out/Applications/"
+
+    ln -s \
+      "$out/Applications/QLMarkdown.app/Contents/Resources/qlmarkdown_cli" \
+      "$out/bin/qlmarkdown_cli"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Quick Look extension for Markdown previews on macOS";
+    homepage = "https://github.com/sbarex/QLMarkdown";
+    changelog = "https://github.com/sbarex/QLMarkdown/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kinnrai ];
+    mainProgram = "qlmarkdown_cli";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
