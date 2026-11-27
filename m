From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spacewalk: init at 0.1.2
Date: Fri, 27 Nov 2026 14:59:02 +0000
Message-ID: <594213.patch.105103888aec@nixpkgs.nixlore.dev>
In-Reply-To: <594213@nixpkgs.nixlore.dev>
References: <594213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594213/commits/105103888aec41c3c4fe25c6abde4d51e9eb6aa7
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sp/spacewalk/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sp/spacewalk/package.nix

diff --git a/pkgs/by-name/sp/spacewalk/package.nix b/pkgs/by-name/sp/spacewalk/package.nix
new file mode 100644
index 000000000000..beb295ff284c
--- /dev/null
+++ b/pkgs/by-name/sp/spacewalk/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchurl,
+  lib,
+  stdenvNoCC,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "spacewalk";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "https://github.com/InsaneArts/Spacewalk/releases/download/v${finalAttrs.version}/Spacewalk-v${finalAttrs.version}.zip";
+    hash = "sha256-U6LJJ1dv4OR6HDJCjENxcXRwacKxDh3+JUC2h401vuI=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R Spacewalk.app "$out/Applications/"
+    ln -s ../Applications/Spacewalk.app/Contents/MacOS/spacewalk-cli "$out/bin/spacewalk"
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/InsaneArts/Spacewalk/releases/tag/v${finalAttrs.version}";
+    description = "Animated switching between macOS Spaces";
+    homepage = "https://github.com/InsaneArts/Spacewalk";
+    license = lib.licenses.mit;
+    longDescription = ''
+      Spacewalk provides animated transitions when switching between macOS Spaces.
+      It requires macOS 26.6 or newer on Apple Silicon.
+    '';
+    mainProgram = "spacewalk";
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
