From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xperifirm: init at 5.8.1
Date: Fri, 13 Mar 2026 12:28:31 +0000
Message-ID: <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
In-Reply-To: <499538@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538/commits/5d4ba9cc6d497f7d58c14b2cf4cfe4de67691f57
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xperifirm/package.nix | 75 +++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/xp/xperifirm/package.nix

diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
new file mode 100644
index 000000000000..8aafed8a9698
--- /dev/null
+++ b/pkgs/by-name/xp/xperifirm/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  gnome-themes-extra,
+  mono,
+  makeWrapper,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+
+  exePlatformSuffix =
+    if hostPlatform.isx86_64 then
+      "x64"
+    else if hostPlatform.isAarch64 then
+      "arm64"
+    else if hostPlatform.isx86_32 then
+      "x86"
+    else
+      throw "Unsupported platform: ${hostPlatform.system}";
+
+  exe = "XperiFirm-" + exePlatformSuffix + ".exe";
+in
+stdenv.mkDerivation {
+  pname = "xperifirm";
+  version = "5.8.1";
+
+  src = fetchzip {
+    url = "https://xdaforums.com/attachments/xperifirm-5-8-1-by-igor-eisberg-zip.6286497/";
+    extension = "zip";
+    stripRoot = false;
+    hash = "sha256-G/wF2wwEbD6+zt20cIoGtFlYCyie2roDP7TO9FBfUuo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin" "$out/lib/xperifirm"
+    cp "${exe}" "$out/lib/xperifirm"
+
+    makeWrapper "${lib.getExe mono}" "$out/bin/XperiFirm" \
+      --add-flags "$out/lib/xperifirm/${exe}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Allows you to download the current firmware for all Sony Xperia-line smartphones, tablets and accessories released since 2013 (excluding Xperia R1/R1 Plus)";
+    homepage = "https://xdaforums.com/t/tool-xperifirm-xperia-firmware-downloader-v5-8-1.2834142/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ toastal ];
+    mainProgram = "XperiFirm";
+    platforms =
+      let
+        # Mono can run on many platforms, but the executables are only built
+        # for these architectures. As Mono platform support expands, so too can
+        # this list.
+        supportedArches = [
+          "x86_64"
+          "x86_32"
+          "aarch64"
+        ];
+        supportedPlatform = platform: lib.any (arch: lib.hasPrefix arch platform) supportedArches;
+      in
+      lib.filter supportedPlatform mono.meta.platforms;
+  };
+}
