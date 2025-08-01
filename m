From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucon64: init at 2.2.2
Date: Fri, 01 Aug 2025 11:18:29 +0000
Message-ID: <430088.patch.628d69a66579@nixpkgs.nixlore.dev>
In-Reply-To: <430088@nixpkgs.nixlore.dev>
References: <430088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430088/commits/628d69a665796b70db9ecc493f8ebf6bbb021e0a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucon64/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/uc/ucon64/package.nix

diff --git a/pkgs/by-name/uc/ucon64/package.nix b/pkgs/by-name/uc/ucon64/package.nix
new file mode 100644
index 000000000000..7f5551fd7108
--- /dev/null
+++ b/pkgs/by-name/uc/ucon64/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  versionCheckHook,
+  libusb1,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ucon64";
+  version = "2.2.2";
+
+  src = fetchurl {
+    url = "https://sourceforge.net/projects/ucon64/files/ucon64/ucon64-${finalAttrs.version}/ucon64-${finalAttrs.version}-src.tar.gz/download";
+    name = "ucon64-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-4QCtSjD2wZq96Y42HGoOysTkBHf1TPt1SYxczSH7Ohg=";
+  };
+
+  buildInputs = [
+    zlib
+    libusb1
+  ];
+
+  sourceRoot = "ucon64-${finalAttrs.version}-src/src";
+
+  # Disable parallel on ARM (sys/io.h is x86-only)
+  configureFlags = lib.optionals (!stdenv.hostPlatform.isx86) [
+    "--disable-parallel"
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ucon64 -t $out/bin/
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Tool to backup video game cartridges and perform various ROM operations";
+    homepage = "https://ucon64.sourceforge.io/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "ucon64";
+  };
+})
