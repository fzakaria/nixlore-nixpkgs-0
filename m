From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] intelrdfpmath: init at 2.0U3
Date: Sun, 24 Aug 2025 20:15:36 +0000
Message-ID: <436566.patch.fd01390c9dc8@nixpkgs.nixlore.dev>
In-Reply-To: <436566@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566/commits/fd01390c9dc844384cd9e78af8af7cdd68fdafc6
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelrdfpmath/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/in/intelrdfpmath/package.nix

diff --git a/pkgs/by-name/in/intelrdfpmath/package.nix b/pkgs/by-name/in/intelrdfpmath/package.nix
new file mode 100644
index 000000000000..5943874095a0
--- /dev/null
+++ b/pkgs/by-name/in/intelrdfpmath/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "intelrdfpmath";
+  version = "2.0U3";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "http://www.netlib.org/misc/intel/IntelRDFPMathLib${
+      builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }.tar.gz";
+    hash = "sha256-E/aSSy7XHfmxN6ffmHBqDcw7Q8KDoOMvi26tykMFE2o=";
+  };
+
+  # unpacks to multiple dirs
+  sourceRoot = "LIBRARY";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t "$out/lib" *.a
+    install -Dm444 -t "$dev/include" src/bid_{conf,functions}.h
+    mkdir -p "$out/lib/pkgconfig"
+    cat > "$out/lib/pkgconfig/intelmathlib.pc" << EOF
+    Name: intelmathlib
+    Version: ${builtins.replaceStrings [ "U" ] [ " Update " ] finalAttrs.version}
+    Description: Intel Decimal Floating point math library
+    Requires:
+    Libs: -L$out/lib -lbid
+    Cflags: -I$dev/include/
+    EOF
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Software implementation of the IEEE 754-2008 Decimal Floating-Point Arithmetic specification";
+    longDescription = ''
+      Software implementation of the IEEE 754-2008 Decimal Floating-Point
+      Arithmetic specification, aimed at financial applications, especially in
+      cases where legal requirements make it necessary to use decimal, and not
+      binary floating-point arithmetic (as computation performed with binary
+      floating-point operations may introduce small, but unacceptable errors).
+    '';
+    homepage = "https://www.intel.com/content/www/us/en/developer/articles/tool/intel-decimal-floating-point-math-library.html";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    platforms = lib.platforms.all;
+  };
+})
