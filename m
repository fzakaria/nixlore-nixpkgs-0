From: "Alex Yosifov" <sashomasho@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] viber: apply nixfmt formatting
Date: Fri, 19 Jun 2026 17:31:23 +0000
Message-ID: <533364.patch.2aa14aac4843@nixpkgs.nixlore.dev>
In-Reply-To: <533364@nixpkgs.nixlore.dev>
References: <533364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533364/commits/2aa14aac4843cb6381dcbb9142f17aa49decb706
X-GitHub-Login: sashomasho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viber/package.nix | 96 +++++++++++++++----------------
 1 file changed, 48 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 2f607a846d0d..529005141048 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -186,60 +186,60 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    runHook preInstall
+        runHook preInstall
 
-    cp -r . $out
+        cp -r . $out
 
-    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
-      patchelf --set-interpreter ${bintools.dynamicLinker} "$file" || true
-      patchelf --set-rpath ${finalAttrs.libPath}:$out/opt/viber/lib $file || true
-    done
+        for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
+          patchelf --set-interpreter ${bintools.dynamicLinker} "$file" || true
+          patchelf --set-rpath ${finalAttrs.libPath}:$out/opt/viber/lib $file || true
+        done
 
-    # Build a shim that re-exports valuePush/valuePop with the old LIBXML2_2.4.30
-    # version tag. Qt6WebEngine in Viber was compiled against libxml2 < 2.13 where
-    # these were public API; 2.13+ renamed them to xmlXPathValuePush/Pop and dropped
-    # the old versioned exports.
-    cat > libxml2-compat.c << 'EOF'
-#include <libxml/xpathInternals.h>
-#undef valuePush
-#undef valuePop
-int valuePush(xmlXPathParserContextPtr ctxt, xmlXPathObjectPtr value) {
-    return xmlXPathValuePush(ctxt, value);
-}
-xmlXPathObjectPtr valuePop(xmlXPathParserContextPtr ctxt) {
-    return xmlXPathValuePop(ctxt);
-}
-EOF
-    cat > libxml2-compat.map << 'EOF'
-LIBXML2_2.4.30 {
-  global: valuePush; valuePop;
-  local: *;
-};
-EOF
-    $CC -shared -fPIC -o $out/opt/viber/lib/libxml2-compat.so libxml2-compat.c \
-      -I${libxml2.dev}/include/libxml2 \
-      -L${lib.getLib libxml2}/lib -lxml2 \
-      -Wl,--version-script=libxml2-compat.map
+        # Build a shim that re-exports valuePush/valuePop with the old LIBXML2_2.4.30
+        # version tag. Qt6WebEngine in Viber was compiled against libxml2 < 2.13 where
+        # these were public API; 2.13+ renamed them to xmlXPathValuePush/Pop and dropped
+        # the old versioned exports.
+        cat > libxml2-compat.c << 'EOF'
+    #include <libxml/xpathInternals.h>
+    #undef valuePush
+    #undef valuePop
+    int valuePush(xmlXPathParserContextPtr ctxt, xmlXPathObjectPtr value) {
+        return xmlXPathValuePush(ctxt, value);
+    }
+    xmlXPathObjectPtr valuePop(xmlXPathParserContextPtr ctxt) {
+        return xmlXPathValuePop(ctxt);
+    }
+    EOF
+        cat > libxml2-compat.map << 'EOF'
+    LIBXML2_2.4.30 {
+      global: valuePush; valuePop;
+      local: *;
+    };
+    EOF
+        $CC -shared -fPIC -o $out/opt/viber/lib/libxml2-compat.so libxml2-compat.c \
+          -I${libxml2.dev}/include/libxml2 \
+          -L${lib.getLib libxml2}/lib -lxml2 \
+          -Wl,--version-script=libxml2-compat.map
 
-    mkdir $out/bin
-    # qt.conf is not working, so override everything using environment variables
-    makeWrapper $out/opt/viber/Viber $out/bin/viber \
-      --set QT_QPA_PLATFORM "xcb" \
-      --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
-      --set QT_XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
-      --set QTCOMPOSE "${libx11.out}/share/X11/locale" \
-      --set QML2_IMPORT_PATH "$out/opt/viber/qml" \
-      --prefix LD_PRELOAD : "$out/opt/viber/lib/libxml2-compat.so"
+        mkdir $out/bin
+        # qt.conf is not working, so override everything using environment variables
+        makeWrapper $out/opt/viber/Viber $out/bin/viber \
+          --set QT_QPA_PLATFORM "xcb" \
+          --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
+          --set QT_XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb" \
+          --set QTCOMPOSE "${libx11.out}/share/X11/locale" \
+          --set QML2_IMPORT_PATH "$out/opt/viber/qml" \
+          --prefix LD_PRELOAD : "$out/opt/viber/lib/libxml2-compat.so"
 
-    mv $out/usr/share $out/share
-    rm -rf $out/usr
-    # Fix the desktop link
-    substituteInPlace $out/share/applications/viber.desktop \
-      --replace-fail "/opt/viber/" "$out/opt/viber/"
-    # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
-    ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/opt/viber/lib/libxml2.so.2"
+        mv $out/usr/share $out/share
+        rm -rf $out/usr
+        # Fix the desktop link
+        substituteInPlace $out/share/applications/viber.desktop \
+          --replace-fail "/opt/viber/" "$out/opt/viber/"
+        # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
+        ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/opt/viber/lib/libxml2.so.2"
 
-    runHook postInstall
+        runHook postInstall
   '';
 
   dontStrip = true;
