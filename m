From: "Stanislaw Pitucha" <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hammerspoon: init at 1.1.0
Date: Wed, 07 Oct 2026 03:52:27 +0000
Message-ID: <571168.patch.756a949e8514@nixpkgs.nixlore.dev>
In-Reply-To: <571168@nixpkgs.nixlore.dev>
References: <571168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571168/commits/756a949e8514135c7529b8c1f0fe4c886a8c4ecd
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-More-portable-mkCertTemplate.patch   |  40 +++++
 pkgs/by-name/ha/hammerspoon/package.nix       | 161 ++++++++++++++++++
 .../darwin/by-name/si/sigtool/package.nix     |  14 +-
 3 files changed, 206 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ha/hammerspoon/0001-More-portable-mkCertTemplate.patch
 create mode 100644 pkgs/by-name/ha/hammerspoon/package.nix

diff --git a/pkgs/by-name/ha/hammerspoon/0001-More-portable-mkCertTemplate.patch b/pkgs/by-name/ha/hammerspoon/0001-More-portable-mkCertTemplate.patch
new file mode 100644
index 000000000000..d68703dbbf8e
--- /dev/null
+++ b/pkgs/by-name/ha/hammerspoon/0001-More-portable-mkCertTemplate.patch
@@ -0,0 +1,40 @@
+From 306af23df759f3aa7b8ed2dc337c2c7c6c732e48 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Stanis=C5=82aw=20Pitucha?= <git@viraptor.info>
+Date: Wed, 7 Oct 2026 14:22:23 +1100
+Subject: [PATCH] More portable mkCertTemplate
+
+---
+ extensions/httpserver/mkCertTemplate.sh | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/extensions/httpserver/mkCertTemplate.sh b/extensions/httpserver/mkCertTemplate.sh
+index 5611e15c..92bd9517 100755
+--- a/extensions/httpserver/mkCertTemplate.sh
++++ b/extensions/httpserver/mkCertTemplate.sh
+@@ -5,12 +5,12 @@ set -o pipefail
+ 
+ echo "== Using /usr/bin/openssl. PATH would use: $(which openssl)"
+ echo "== Generating a private key and using it to sign an x509:"
+-/usr/bin/openssl req -x509 -newkey rsa:2048 -outform DER -out cert.cer -config openssl.conf -set_serial 106 >/dev/null
++openssl req -x509 -newkey rsa:2048 -outform DER -out cert.cer -config openssl.conf -set_serial 106 >/dev/null
+ 
+ echo ""
+ 
+ echo "== Dumping ASN.1 structure of cert.cer:"
+-/usr/bin/openssl asn1parse -inform DER -in cert.cer -dump -i >cert.cer.asn1
++openssl asn1parse -inform DER -in cert.cer -dump -i >cert.cer.asn1
+ 
+ echo ""
+ 
+@@ -37,7 +37,7 @@ echo "#define kCSRLength     ${CSR_LENGTH}u" >>${INCLUDE_FILE}
+ echo "" >>${INCLUDE_FILE}
+ 
+ echo "=== Dumping template certificate bytes..."
+-/usr/bin/openssl x509 -C -inform DER -in cert.cer -noout | sed -n '/XXX_certificate/,$p' | sed -e 's/unsigned char XXX_certificate/static uint8_t const kCertTemplate/' >>${INCLUDE_FILE}
++xxd -i cert.cer | sed '/cert_cer_len/d' | sed -e 's/unsigned char cert_cer/static uint8_t const kCertTemplate/' >>${INCLUDE_FILE}
+ 
+ echo "=== Tidying..."
+ rm -rv cert.cer
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/ha/hammerspoon/package.nix b/pkgs/by-name/ha/hammerspoon/package.nix
new file mode 100644
index 000000000000..3b604a113e42
--- /dev/null
+++ b/pkgs/by-name/ha/hammerspoon/package.nix
@@ -0,0 +1,161 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  swiftPackages,
+  apple-sdk_26,
+  ibtool,
+  libtapi,
+  darwin,
+  sqlite,
+  libedit,
+  openssl,
+  zlib,
+  python3,
+  re-intentbuilderc,
+  re-appintentsmetadataprocessor,
+  re-plistbuddy,
+  actool,
+  rsync,
+  libxml2,
+  dumppif,
+  xxd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hammerspoon";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Hammerspoon";
+    repo = "hammerspoon";
+    rev = finalAttrs.version;
+    hash = "sha256-2CQcYA7TP1gOd9DZiQbP2lbsMZwj5GEBn0zNwWx51pM=";
+  };
+
+  nativeBuildInputs = [
+    apple-sdk_26
+    actool
+    dumppif
+    swiftPackages.swift-build
+    swiftPackages.swift
+    ibtool
+    openssl
+    libtapi.bin
+    re-intentbuilderc
+    re-appintentsmetadataprocessor
+    re-plistbuddy
+    rsync
+    xxd
+  ];
+
+  buildInputs = [ sqlite libedit.dev zlib libxml2 darwin.ICU ];
+  dontStrip = true;
+  dontPatchShebangs = true;
+
+  patches = [
+    ./0001-More-portable-mkCertTemplate.patch
+  ];
+
+  # 1. We can't use something like
+  #   "CLANG_EXPLICIT_MODULES_LIBCLANG_PATH": "${llvmPackages.libclang.lib}/lib/libclang.dylib"
+  # because the Apple's clang has some extra functionality that can be detected/confirmed at build time.
+  # 2. We disable warning as errors, because there's bound to be warnings.
+  # 3. swbuild uses `$(LD) -Xlinker ...` which doesn't work with `ld`. We need to use the compiler as the linker.
+  postPatch = ''
+    cat > settings.json <<EOF
+{
+  "overrides": {
+    "environmentConfig": {
+      "table": {
+        "CODESIGN": "${darwin.sigtool2}/bin/codesign",
+        "CODE_SIGN_IDENTITY": "-",
+        "CODE_SIGN_INJECT_BASE_ENTITLEMENTS": "NO",
+        "LD": "clang",
+        "CLANG_ENABLE_EXPLICIT_MODULES": "NO",
+        "GCC_TREAT_WARNINGS_AS_ERRORS": "NO",
+        "SWIFT_STDLIB_TOOL_STRIP_BITCODE": "NO",
+        "ARCHS": "arm64",
+        "ONLY_ACTIVE_ARCH": "YES"
+      }
+    }
+  }
+}
+EOF
+    substituteInPlace extensions/hash/algorithms.m \
+      --replace-fail "@import zlib ;" "#include <zlib.h>"
+    substituteInPlace extensions/hash/libhash.m \
+      --replace-fail "@import zlib ;" "#include <zlib.h>"
+    substituteInPlace Hammerspoon.xcodeproj/project.pbxproj \
+      --replace-fail "/bin/mkdir" "mkdir"
+    substituteInPlace scripts/docs/bin/build_docs.py \
+      --replace-fail '/usr/bin/env -S -P/usr/bin:''${PATH} python3' "${lib.getExe python3}"
+    substituteInPlace Pods/Pods.xcodeproj/project.pbxproj \
+      --replace-fail 'ditto' "cp -L"
+
+    substituteInPlace "Pods/Target Support Files/CocoaHTTPServer/CocoaHTTPServer.release.xcconfig" \
+      --replace-fail '$(SDKROOT)/usr/include/libxml2' "${lib.getDev libxml2}/include/libxml2"
+    substituteInPlace "Pods/Target Support Files/Pods-Hammerspoon/Pods-Hammerspoon.release.xcconfig" \
+      --replace-fail 'LIBRARY_SEARCH_PATHS = $(inherited)' 'LIBRARY_SEARCH_PATHS = $(inherited) ${lib.getLib darwin.ICU}/lib'
+    substituteInPlace "Pods/Target Support Files/Pods-Hammerspoon/Pods-Hammerspoon-frameworks.sh" \
+      --replace-fail '/usr/bin/codesign' '${darwin.sigtool2}/bin/codesign'
+    substituteInPlace "Pods/Target Support Files/Pods-Hammerspoon/Pods-Hammerspoon-frameworks.sh" \
+      --replace-fail "rev | cut -d ':' -f1 | awk '{\$1=\$1;print}' | rev" "awk -F': *' '{print \$NF}'"
+    substituteInPlace "scripts/update_version_build_numbers.sh" \
+      --replace-fail 'git=' 'git="" #'
+    substituteInPlace "scripts/update_version_build_numbers.sh" \
+      --replace-fail 'versionNumber=' 'versionNumber="${finalAttrs.version}" #'
+    substituteInPlace "scripts/update_version_build_numbers.sh" \
+      --replace-fail 'buildNumber=' 'buildNumber="0" #'
+    substituteInPlace "scripts/update_version_build_numbers.sh" \
+      --replace-fail '/usr/libexec/PlistBuddy' '${lib.getExe' re-plistbuddy "PlistBuddy"}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    #set -x
+    ls -la
+    export DEVELOPER_DIR=${apple-sdk_26}
+    # module dependency discovery doesn't work, so we have to list them
+    for component in Pods-Hammerspoon CocoaHTTPServer ASCIImage CocoaAsyncSocket PocketSocket MIKMIDI Sparkle SocketRocket ORSSerialPort lua LuaSkin Sentry Hammerspoon ; do
+      if ! swbuild build Hammerspoon.xcworkspace --target $component --configuration Release --derivedDataPath $PWD/build --buildParametersFile $PWD/settings.json ; then
+        echo "=== dev out ==="
+        #find build/Products/Release/Hammerspoon.app
+        exit 1
+      fi
+    done
+    ${darwin.sigtool2}/bin/codesign \
+      --force --sign - \
+      -o runtime \
+      --entitlements Hammerspoon/Hammerspoon.entitlements \
+      --generate-entitlement-der \
+      --timestamp=none \
+      build/Products/Release/Hammerspoon.app
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r build/Products/Release/Hammerspoon.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Staggeringly powerful macOS desktop automation with Lua";
+    homepage = "https://www.hammerspoon.org";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      viraptor
+    ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
index d565bd4fb8c8..7dc17bd39dae 100644
--- a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
+++ b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
@@ -4,26 +4,22 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  libplist,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sigtool";
-  version = "0.1.3";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
-    owner = "thefloweringash";
+    owner = "nix-community";
     repo = "sigtool";
     rev = "v${version}";
-    sha256 = "sha256-K3VSFaqcZEomF7kROJz+AwxdW1MmxxEFDaRnWnzcw54=";
+    sha256 = "sha256-Wo79MS9s70jZ9Z9J3XUrjED3zO2gaDtYc03Peqi0Gyk=";
   };
 
-  patches = [
-    # Fix missing `UINT64_C` when building with GCC on Linux
-    ./0001-fix-build-with-gcc.patch
-  ];
-
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [ openssl libplist ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
