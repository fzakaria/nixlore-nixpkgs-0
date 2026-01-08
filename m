From: "NullPointerDepressiveDisorder" <96403086+NullPointerDepressiveDisorder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] middledrag: init at 1.4.2.4
Date: Thu, 08 Jan 2026 03:26:20 +0000
Message-ID: <477963.patch.5b3ef725c9d1@nixpkgs.nixlore.dev>
In-Reply-To: <477963@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963/commits/5b3ef725c9d194f81ba525d293c811cbf5728665
X-GitHub-Login: NullPointerDepressiveDisorder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MiddleDrag, a macOS menu bar utility for three-finger drag simulation.
Uses private MultitouchSupport.framework for trackpad gesture detection.

middledrag: fixed package.nix

middledrag: 1.4.2.2

middledrag: 1.4.2.3

middledrag: enhance unpack phase with hooks and ensure strict dependencies

middledrag: 1.4.2.4
---
 pkgs/by-name/mi/middledrag/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/mi/middledrag/package.nix

diff --git a/pkgs/by-name/mi/middledrag/package.nix b/pkgs/by-name/mi/middledrag/package.nix
new file mode 100644
index 000000000000..cac14d167814
--- /dev/null
+++ b/pkgs/by-name/mi/middledrag/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  xar,
+  cpio,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "middledrag";
+  version = "1.4.2.4";
+
+  src = fetchurl {
+    url = "https://github.com/NullPointerDepressiveDisorder/MiddleDrag/releases/download/v${finalAttrs.version}/MiddleDrag-${finalAttrs.version}.pkg";
+    hash = "sha256-1p81RpfbVz9d+1Utx7LiMoK8cn0pKOndOWDl8nUyr7w=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    xar
+    cpio
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    xar -x -f $src
+    cat Payload | gunzip -dc | cpio -i
+    runHook postUnpack
+  '';
+
+  sourceRoot = "Applications/MiddleDrag.app";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r . $out/Applications/MiddleDrag.app
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Three-finger click and drag simulation for macOS trackpads";
+    homepage = "https://middledrag.app";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nullpointerdepressivedisorder ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "MiddleDrag";
+    platforms = lib.platforms.darwin;
+  };
+})
