From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] saa: init at 1.5.0
Date: Tue, 14 Apr 2026 20:51:29 +0000
Message-ID: <510096.patch.627a0dc8021e@nixpkgs.nixlore.dev>
In-Reply-To: <510096@nixpkgs.nixlore.dev>
References: <510096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510096/commits/627a0dc8021e72db0b363feb7599fcbda838e393
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saa/package.nix | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sa/saa/package.nix

diff --git a/pkgs/by-name/sa/saa/package.nix b/pkgs/by-name/sa/saa/package.nix
new file mode 100644
index 000000000000..8e0501adf32f
--- /dev/null
+++ b/pkgs/by-name/sa/saa/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  autoPatchelfHook,
+}:
+
+let
+  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
+  downloadId = if stdenv.hostPlatform.isAarch64 then "1075" else "1072";
+  date = "20260210";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "saa";
+  version = "1.5.0";
+
+  src = fetchurl {
+    url = "https://www.supermicro.com/Bios/sw_download/${downloadId}/saa_${finalAttrs.version}_Linux_${arch}_${date}.tar.gz";
+    hash =
+      if stdenv.hostPlatform.isAarch64 then
+        "sha256-oC18zcozDv3m6BoPtbErEO4nYgXYK9reWMWbAOA+4oc="
+      else
+        "sha256-1WujoJiHoerOshwu94Qq3y+HT0sFXqTVNdG9e7zjOHg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [
+    zlib
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin" "$out/opt/saa"
+    cp -r . "$out/opt/saa/"
+    ln -s "$out/opt/saa/saa" "$out/bin/saa"
+    runHook postInstall
+  '';
+
+  dontPatchShebangs = true;
+  autoPatchelfIgnoreMissingDeps = [ "*" ];
+
+  meta = {
+    description = "Supermicro SuperServer Automation Assistant for firmware and configuration management";
+    homepage = "https://www.supermicro.com/en/support/resources/downloadcenter/smsdownload?category=SAA";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ sorki ];
+    mainProgram = "saa";
+  };
+})
