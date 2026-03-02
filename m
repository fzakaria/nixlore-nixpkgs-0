From: "neural-blade" <64137177+neural-blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-opencl-runtime: init at 2025.3.2-832
Date: Mon, 02 Mar 2026 20:35:16 +0000
Message-ID: <495948.patch.b9a77bfe336b@nixpkgs.nixlore.dev>
In-Reply-To: <495948@nixpkgs.nixlore.dev>
References: <495948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495948/commits/b9a77bfe336b4eb1715af9bed307dd2d72595a39
X-GitHub-Login: carmelosca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-opencl-runtime/package.nix       | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/in/intel-opencl-runtime/package.nix

diff --git a/pkgs/by-name/in/intel-opencl-runtime/package.nix b/pkgs/by-name/in/intel-opencl-runtime/package.nix
new file mode 100644
index 000000000000..be3ff27e0b03
--- /dev/null
+++ b/pkgs/by-name/in/intel-opencl-runtime/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  onetbb,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "intel-opencl-runtime";
+  version = "2025.3.2-832";
+
+  src = fetchurl {
+    url = "https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-compiler-shared-runtime-${lib.versions.majorMinor finalAttrs.version}-${finalAttrs.version}_amd64.deb";
+    hash = "sha256-E2P3NQ44TeUyMOqtW65rjPxWQEiwEiiesfT5sR2aDew=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    onetbb
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/etc/OpenCL/vendors
+
+    cp -d opt/intel/oneapi/compiler/${lib.versions.majorMinor finalAttrs.version}/lib/* $out/lib
+    rm -f $out/lib/libOpenCL.so*
+    echo "$out/lib/libintelocl.so" > $out/etc/OpenCL/vendors/intel64.icd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Intel oneAPI OpenCL runtime library for Intel Core and Xeon processors";
+    homepage = "https://software.intel.com/content/www/us/en/develop/tools/oneapi.html";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ neural-blade ];
+  };
+})
