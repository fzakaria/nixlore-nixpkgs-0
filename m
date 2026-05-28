From: "qrzbing" <qrzbing@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aionui-web: init at 2.1.5
Date: Thu, 28 May 2026 06:09:29 +0000
Message-ID: <525116.patch.377c07ec380b@nixpkgs.nixlore.dev>
In-Reply-To: <525116@nixpkgs.nixlore.dev>
References: <525116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525116/commits/377c07ec380b66a82e3a22959a1bdd9640faa113
X-GitHub-Login: qrzbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-5.5
---
 pkgs/by-name/ai/aionui-web/package.nix | 57 ++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ai/aionui-web/package.nix

diff --git a/pkgs/by-name/ai/aionui-web/package.nix b/pkgs/by-name/ai/aionui-web/package.nix
new file mode 100644
index 000000000000..e0860e21cd4f
--- /dev/null
+++ b/pkgs/by-name/ai/aionui-web/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  xz,
+  zlib,
+  gcc-unwrapped,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "aionui-web";
+  version = "2.1.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/iOfficeAI/AionUi/releases/download/v${finalAttrs.version}/aionui-web-${finalAttrs.version}-linux-x86_64.tar.gz";
+    hash = "sha256-QPNgXZhprIfYP+phIlLFsyY+PjRctOeAN7kaUAp1PQw=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    xz
+    zlib
+    gcc-unwrapped.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/aionui-web $out/bin
+    cp -r ./. "$out/share/aionui-web/"
+    chmod +x "$out/share/aionui-web/aionui-web"
+    ln -s "$out/share/aionui-web/aionui-web" "$out/bin/aionui-web"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cowork with AI agents through a Web UI";
+    homepage = "https://github.com/iOfficeAI/AionUi";
+    changelog = "https://github.com/iOfficeAI/AionUi/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "aionui-web";
+    maintainers = with lib.maintainers; [ qrzbing ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
