From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mosflm: init at 7.4.0
Date: Tue, 24 Nov 2026 11:41:57 +0000
Message-ID: <592532.patch.969a44ab29ca@nixpkgs.nixlore.dev>
In-Reply-To: <592532@nixpkgs.nixlore.dev>
References: <592532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592532/commits/969a44ab29cad4a148f2dd18aecea714487096d2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mosflm/package.nix | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/mo/mosflm/package.nix

diff --git a/pkgs/by-name/mo/mosflm/package.nix b/pkgs/by-name/mo/mosflm/package.nix
new file mode 100644
index 000000000000..26f4185ad80e
--- /dev/null
+++ b/pkgs/by-name/mo/mosflm/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  libccp4,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mosflm";
+  version = "7.4.0";
+
+  src =
+    if stdenv.hostPlatform.isDarwin then
+      fetchurl {
+        url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
+          builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
+        }/downloads/imosflm-${finalAttrs.version}-osx-64.zip";
+        hash = "sha256-+FxiBmIj7Uzed0lGIkPQdiDfefTnM+ZALaZyASydYP8=";
+      }
+    else
+      fetchurl {
+        url = "https://www.mrc-lmb.cam.ac.uk/harry/imosflm/ver${
+          builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
+        }/downloads/imosflm-${finalAttrs.version}-linux-64.zip";
+        hash = "sha256-2we0K09W31LKgn9SHLGti50EA/zhbX+CWWuQGCSKW18=";
+      };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+  ];
+
+  # mosflm statically links against its own libccp4, which as the syminfo.lib environment variable problem.
+  # Here, we circumvent it by creating a little wrapper script that calls mosflm after setting the SYMINFO variable.
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/mosflm $out/bin/mosflm-raw
+    makeWrapper $out/bin/mosflm-raw $out/bin/mosflm --set SYMINFO ${libccp4}/share/syminfo.lib --add-flags -n
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Program for integrating single crystal diffraction data from area detectors";
+    homepage = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ pmiddend ];
+    platforms = lib.platforms.darwin ++ [
+      "x86_64-linux"
+    ];
+    # This is the statically-linked, pre-built binary of mosflm. Compiling it ourselves turns out to be very difficult
+    # since the build process is very hard-coded for a specific machine, architecture, and libraries.
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
