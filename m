From: "Roberto Esposito" <roberto.esposito@unito.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vorssaint: init at 3.4.1
Date: Thu, 15 Oct 2026 18:19:57 +0000
Message-ID: <574546.patch.5f3c800a7375@nixpkgs.nixlore.dev>
In-Reply-To: <574546@nixpkgs.nixlore.dev>
References: <574546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574546/commits/5f3c800a7375dc6f47ec308de2cd32b4c36a9348
X-GitHub-Login: boborbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 pkgs/by-name/vo/vorssaint/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/vo/vorssaint/package.nix

diff --git a/pkgs/by-name/vo/vorssaint/package.nix b/pkgs/by-name/vo/vorssaint/package.nix
new file mode 100644
index 000000000000..722eafab45d6
--- /dev/null
+++ b/pkgs/by-name/vo/vorssaint/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "vorssaint";
+  version = "3.4.1";
+
+  src = fetchurl {
+    url = "https://github.com/vorssaint/vorssaint-utils/releases/download/v${finalAttrs.version}/Vorssaint-${finalAttrs.version}.dmg";
+    hash = "sha256-08690HeVgmKU2CGUbLHUD16LhdKIOoEVPFUgRsyAqzo=";
+  };
+
+  nativeBuildInputs = [ undmg ];
+  sourceRoot = ".";
+  dontConfigure = true;
+  dontBuild = true;
+  # Preserve the signed upstream bundle without stripping or rewriting it.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications"
+    cp -R Vorssaint.app "$out/Applications/"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Modular macOS menu bar toolkit";
+    homepage = "https://github.com/vorssaint/vorssaint-utils";
+    changelog = "https://github.com/vorssaint/vorssaint-utils/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.boborbt ];
+  };
+})
