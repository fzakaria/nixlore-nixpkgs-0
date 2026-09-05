From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-html-languageserver: init at 1.136.1
Date: Sat, 05 Sep 2026 03:05:48 +0000
Message-ID: <560092.patch.1c99c98a8912@nixpkgs.nixlore.dev>
In-Reply-To: <560092@nixpkgs.nixlore.dev>
References: <560092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560092/commits/1c99c98a8912e7dae0de955b5b0f4d6e802ad871
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../vs/vscode-html-languageserver/package.nix | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/vs/vscode-html-languageserver/package.nix

diff --git a/pkgs/by-name/vs/vscode-html-languageserver/package.nix b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
new file mode 100644
index 000000000000..7a7cebe208aa
--- /dev/null
+++ b/pkgs/by-name/vs/vscode-html-languageserver/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nodejs,
+  typescript,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "vscode-html-languageserver";
+  version = "1.136.1";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "vscode";
+    tag = finalAttrs.version;
+    hash = "sha256-Y6FRttdpn353w/ykJbaE+NjM1NfXQewl9Fgux7m10lk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/extensions/html-language-features/server";
+
+  npmDepsHash = "sha256-3LdWhp2wJwa0jQgkVZPH3ae8RexS1SU07xaPjM+XcWQ=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    typescript
+  ];
+
+  preBuild = ''
+    ln -s ${typescript}/lib/node_modules/typescript node_modules/typescript
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    tsc -p . \
+      --typeRoots ./node_modules/@types \
+      --moduleResolution bundler
+
+    runHook postBuild
+  '';
+
+  dontNpmBuild = true;
+
+  postInstall = ''
+    ln -s ${typescript}/lib/node_modules/typescript \
+      $out/lib/node_modules/vscode-html-languageserver/node_modules/typescript
+
+    makeBinaryWrapper ${lib.getExe nodejs} $out/bin/vscode-html-languageserver \
+      --add-flags $out/lib/node_modules/vscode-html-languageserver/out/node/htmlServerMain.js
+
+    ln -s $out/bin/vscode-html-languageserver $out/bin/vscode-html-language-server
+  '';
+
+  meta = {
+    description = "HTML language server";
+    homepage = "https://github.com/microsoft/vscode/tree/${finalAttrs.src.tag}/extensions/html-language-features/server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+    mainProgram = "vscode-html-languageserver";
+  };
+})
