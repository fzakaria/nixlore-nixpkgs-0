From: "LiveFaceSwap AI" <support@livefaceswap.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] livefaceswap: init at 0.2.7
Date: Sat, 12 Sep 2026 13:53:24 +0000
Message-ID: <562601.patch.9ca2cb017bda@nixpkgs.nixlore.dev>
In-Reply-To: <562601@nixpkgs.nixlore.dev>
References: <562601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562601/commits/9ca2cb017bda7ef24ea5f4662d6cc27e41410e3c
X-GitHub-Login: cabbagehao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/li/livefaceswap/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/livefaceswap/package.nix

diff --git a/pkgs/by-name/li/livefaceswap/package.nix b/pkgs/by-name/li/livefaceswap/package.nix
new file mode 100644
index 000000000000..2b3651b933b8
--- /dev/null
+++ b/pkgs/by-name/li/livefaceswap/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "livefaceswap";
+  version = "0.2.7";
+
+  src = fetchurl {
+    url = "https://github.com/LiveFaceSwapAI/livefaceswap/releases/download/v${finalAttrs.version}/LiveFaceSwap-${finalAttrs.version}-nixpkgs-arm64.dmg";
+    hash = "sha256-eiKOGJAkLjNJaO1AURszHhbdB89N8BXUdD17KD9HucU=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "LiveFaceSwap.app";
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/LiveFaceSwap.app" "$out/bin"
+    cp -R . "$out/Applications/LiveFaceSwap.app"
+    ln -s "$out/Applications/LiveFaceSwap.app/Contents/MacOS/LiveFaceSwap" "$out/bin/livefaceswap"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Realtime AI face swap virtual camera for macOS";
+    homepage = "https://livefaceswap.ai/";
+    changelog = "https://github.com/LiveFaceSwapAI/livefaceswap/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    mainProgram = "livefaceswap";
+    maintainers = with lib.maintainers; [ cabbagehao ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
