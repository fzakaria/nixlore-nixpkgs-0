From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtpkcs11ecp: init at 2.18.4.0
Date: Mon, 09 Mar 2026 12:56:19 +0000
Message-ID: <498216.patch.3cb8b4c58a63@nixpkgs.nixlore.dev>
In-Reply-To: <498216@nixpkgs.nixlore.dev>
References: <498216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498216/commits/3cb8b4c58a632a7999047eb0c516f55011d37001
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rutoken (Active Co.) PKCS#11 library.

Change-Id: I5813571a940ff2d4c228375d408a22088f9dbebb
---
 pkgs/by-name/rt/rtpkcs11ecp/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/rt/rtpkcs11ecp/package.nix

diff --git a/pkgs/by-name/rt/rtpkcs11ecp/package.nix b/pkgs/by-name/rt/rtpkcs11ecp/package.nix
new file mode 100644
index 000000000000..a1b514419054
--- /dev/null
+++ b/pkgs/by-name/rt/rtpkcs11ecp/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  pcsclite,
+  ...
+}:
+stdenv.mkDerivation rec {
+  pname = "rtpkcs11ecp";
+  version = "2.18.4.0";
+
+  src = fetchurl {
+    url = "https://download.rutoken.ru/Rutoken/PKCS11Lib/${version}/Linux/x64/librtpkcs11ecp_${version}-1_amd64.deb";
+    hash = "sha256-3alkDqC/EqUYsF5/paody64W3SvkVNVRCetYztclq98=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  buildInputs = [ pcsclite ];
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  unpackCmd = "dpkg -X $curSrc source";
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib"
+    install -D opt/aktivco/rutokenecp/amd64/librtpkcs11ecp.so "$out/lib/librtpkcs11ecp.so"
+
+    runHook postInstall
+  '';
+  fixupPhase = ''
+    runHook preFixup
+
+    autoPatchelf "$out"
+
+    runHook postFixup
+  '';
+
+  meta = {
+    description = "Rutoken PKCS#11 Library";
+    homepage = "https://www.rutoken.ru/";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.maxmosk ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
