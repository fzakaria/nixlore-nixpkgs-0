From: "Mike Sperber" <sperber@deinprogramm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verifast: add Darwin support
Date: Tue, 29 Jul 2025 14:46:35 +0000
Message-ID: <429378.patch.37e81aa5b5d8@nixpkgs.nixlore.dev>
In-Reply-To: <429378@nixpkgs.nixlore.dev>
References: <429378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429378/commits/37e81aa5b5d8c649e475a06659c577c7bcd3c622
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifast/package.nix | 96 ++++++++++++++++++++--------
 1 file changed, 70 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index 6239c16dd2b8..bf1db3540bd2 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -12,10 +12,12 @@
   fontconfig,
   libxml2,
   gnome2,
+  darwin,
 }:
 
 let
 
+  # Linux only
   libPath =
     lib.makeLibraryPath [
       stdenv.cc.libc
@@ -42,35 +44,77 @@ let
     patchelf --set-rpath ${libPath} ${x}
   '';
 
-in
-stdenv.mkDerivation (finalAttrs: {
   pname = "verifast";
   version = "25.08";
 
-  src = fetchurl {
-    url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/verifast-${finalAttrs.version}-linux.tar.gz";
-    sha256 = "sha256-HkABnWrdkb9yFByG9AB/L+Hu9n9FPLf7jx9at9MdUJ8=";
-  };
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    srcs = {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-linux.tar.gz";
+        hash = "sha256-HkABnWrdkb9yFByG9AB/L+Hu9n9FPLf7jx9at9MdUJ8=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-macos-aarch.tar.gz";
+        hash = "sha256-/UicTlA4lFRk3OBgcsiS8YtDGmb7R7d6zeVLZo49HV8=";
+      };
+      x86_64-darwin = fetchurl {
+        url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-macos.tar.gz";
+        hash = "sha256-EVYPcnPsERfs2bqVQMbdR6TAv/ChQDrmCZNRl2Qs1Qw=";
+      };
+    };
+  in
+  {
+    inherit pname version;
+
+    src =
+      srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  dontConfigure = true;
-  dontStrip = true;
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -R bin $out/libexec
+    dontConfigure = true;
+    dontStrip = true;
 
-    ${patchExe "$out/libexec/verifast"}
-    ${patchExe "$out/libexec/vfide"}
-    ${patchLib "$out/libexec/libz3.so"}
-    ln -s $out/libexec/verifast $out/bin/verifast
-    ln -s $out/libexec/vfide    $out/bin/vfide
-  '';
+    nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.sigtool;
+
+    installPhase = ''
+      mkdir -p $out/bin
+      cp -R bin $out/libexec
+    ''
+    + (lib.optionalString stdenv.hostPlatform.isLinux ''
+      ${patchExe "$out/libexec/verifast"}
+      ${patchExe "$out/libexec/vfide"}
+      ${patchLib "$out/libexec/libz3.so"}
+    '')
+    + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+      cp -R lib $out/lib
+      install_name_tool -change '@executable_path/../lib/libz3.dylib' $out/lib/libz3.dylib $out/libexec/verifast
+
+      install_name_tool -change libz3.dylib $out/lib/libz3.dylib $out/libexec/vfide-core
+      ln -s $out/libexec/vfide-core $out/bin/vfide-core
+
+      for f in $out/libexec/vfide-core $out/lib/*.dylib; do
+          for old in `otool -L $f | fgrep homebrew | sed -E 's|^[[:space:]]+([^ ]+).*$|\1|g'`; do
+              new=`echo $old | sed -E 's|/opt/homebrew/.+/lib/([^ ]+)|\1|'`
+              install_name_tool -change $old $out/lib/$new $f
+              codesign --force -s - $f
+          done
+      done
+      # include path points to $out/bin
+      ln -s $out/libexec/*.{h,gh,cfmanifest,c} $out/bin/
+    '')
+    + ''
+      ln -s $out/libexec/verifast $out/bin/verifast
+      ln -s $out/libexec/vfide    $out/bin/vfide
+    '';
 
-  meta = {
-    description = "Verification for C and Java programs via separation logic";
-    homepage = "https://people.cs.kuleuven.be/~bart.jacobs/verifast/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ lib.maintainers.thoughtpolice ];
-  };
-})
+    meta = {
+      description = "Verification for C and Java programs via separation logic";
+      homepage = "https://people.cs.kuleuven.be/~bart.jacobs/verifast/";
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      license = lib.licenses.mit;
+      platforms = builtins.attrNames srcs;
+      maintainers = [ lib.maintainers.thoughtpolice ];
+    };
+  }
+)
