From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] jetbrains.clion,rider,rust-rover: migrate common fixups to hook
Date: Sun, 16 Aug 2026 13:50:17 +0000
Message-ID: <553326.patch.a154ca7e6d59@nixpkgs.nixlore.dev>
In-Reply-To: <553326@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326/commits/a154ca7e6d59327ba507fec160ef9abb087f9d32
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 26 +++----------------
 .../jetbrains/hooks/shared-libs-hook.sh       | 18 +++++++++++++
 .../editors/jetbrains/hooks/shared-libs.nix   | 17 ++++++++++++
 .../editors/jetbrains/ides/clion.nix          |  8 ++----
 .../editors/jetbrains/ides/rider.nix          |  5 ++--
 .../editors/jetbrains/ides/rust-rover.nix     | 13 +++-------
 6 files changed, 47 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/shared-libs-hook.sh
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/shared-libs.nix

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 7416e8d4898a..0825655eb876 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -8,25 +8,6 @@
 
   vmopts ? null,
 }:
-
-let
-  # Common build overrides, fixes, etc.
-  # TODO: These should eventually be moved outside of this file
-  patchSharedLibs = lib.optionalString stdenv.hostPlatform.isLinux ''
-    ls -d \
-      $out/*/bin/*/linux/*/lib/liblldb.so \
-      $out/*/bin/*/linux/*/lib/python3.*/lib-dynload/* \
-      $out/*/plugins/*/bin/*/linux/*/lib/liblldb.so \
-      $out/*/plugins/*/bin/*/linux/*/lib/python3.*/lib-dynload/* |
-    xargs patchelf \
-      --replace-needed libssl.so.10 libssl.so \
-      --replace-needed libssl.so.1.1 libssl.so \
-      --replace-needed libcrypto.so.10 libcrypto.so \
-      --replace-needed libcrypto.so.1.1 libcrypto.so \
-      --replace-needed libcrypt.so.1 libcrypt.so \
-      ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}
-  '';
-in
 {
   # Builders
   mkJetBrainsProduct = callPackage ./builder/default.nix {
@@ -36,9 +17,10 @@ in
 
   # Hooks
   cythonDebugSpeedupsHook = callPackage ./hooks/cython-debug-speedups.nix { };
+  sharedLibsHook = callPackage ./hooks/shared-libs.nix { };
 
   # Sorted alphabetically. Deprecated products and aliases are at the very end.
-  clion = callPackage ./ides/clion.nix { inherit patchSharedLibs; };
+  clion = callPackage ./ides/clion.nix { };
   datagrip = callPackage ./ides/datagrip.nix { };
   dataspell = callPackage ./ides/dataspell.nix { };
   gateway = callPackage ./ides/gateway.nix { };
@@ -49,9 +31,9 @@ in
   phpstorm = callPackage ./ides/phpstorm.nix { };
   pycharm = callPackage ./ides/pycharm.nix { };
   pycharm-oss = callPackage ./ides/pycharm-oss.nix { };
-  rider = callPackage ./ides/rider.nix { inherit patchSharedLibs; };
+  rider = callPackage ./ides/rider.nix { };
   ruby-mine = callPackage ./ides/ruby-mine.nix { };
-  rust-rover = callPackage ./ides/rust-rover.nix { inherit patchSharedLibs; };
+  rust-rover = callPackage ./ides/rust-rover.nix { };
   webstorm = callPackage ./ides/webstorm.nix { };
 
   # Plugins
diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs-hook.sh b/pkgs/applications/editors/jetbrains/hooks/shared-libs-hook.sh
new file mode 100644
index 000000000000..c605bfaa36d9
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/shared-libs-hook.sh
@@ -0,0 +1,18 @@
+#!@shell@
+
+jetbrainsPatchSharedLibs() {
+    ls -d \
+        $out/*/bin/*/linux/*/lib/liblldb.so \
+        $out/*/bin/*/linux/*/lib/python3.*/lib-dynload/* \
+        $out/*/plugins/*/bin/*/linux/*/lib/liblldb.so \
+        $out/*/plugins/*/bin/*/linux/*/lib/python3.*/lib-dynload/* |
+    xargs @patchelf@ \
+        --replace-needed libssl.so.10 libssl.so \
+        --replace-needed libssl.so.1.1 libssl.so \
+        --replace-needed libcrypto.so.10 libcrypto.so \
+        --replace-needed libcrypto.so.1.1 libcrypto.so \
+        --replace-needed libcrypt.so.1 libcrypt.so \
+        @darwinLibxml@
+}
+
+preFixupHooks+=(jetbrainsPatchSharedLibs)
diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
new file mode 100644
index 000000000000..73c90392fc35
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  patchelf,
+}:
+makeSetupHook {
+  name = "shared-libs-hook";
+  substitutions = {
+    patchelf = lib.getExe patchelf;
+    darwinLibxml = lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so";
+  };
+  meta = {
+    description = "Setup hook that rewrites sonames in libraries bundled with JetBrains IDEs";
+    teams = [ lib.teams.jetbrains ];
+  };
+} ./shared-libs-hook.sh
diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index 601049a1d8de..b6c4ea14f04c 100644
--- a/pkgs/applications/editors/jetbrains/ides/clion.nix
+++ b/pkgs/applications/editors/jetbrains/ides/clion.nix
@@ -5,7 +5,6 @@
   jetbrains,
   jetbrains-libdbm,
   fsnotifier,
-  patchSharedLibs,
   dotnetCorePackages,
   python3,
   openssl,
@@ -57,6 +56,8 @@ in
     else
       null;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       python3
@@ -97,9 +98,4 @@ in
           ln -s ${dotnetCorePackages.sdk_10_0-source}/share/dotnet $dir/dotnet
         done
       '';
-
-    postFixup = ''
-      ${attrs.postFixup or ""}
-      ${patchSharedLibs}
-    '';
   })
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 059a4c0ddd9f..66e177cc0712 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -5,7 +5,6 @@
   jetbrains,
   jetbrains-libdbm,
   fsnotifier,
-  patchSharedLibs,
   openssl,
   libxcrypt,
   lttng-ust_2_12,
@@ -60,6 +59,8 @@ in
     else
       null;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+
   # TODO: Some of these dependencies should probably also be added on Darwin - however it seems that JetBrains bundles them all? Unclear.
   #       Somebody with a Darwin machine should investigate this.
   buildInputs =
@@ -104,8 +105,6 @@ in
     postInstall =
       (attrs.postInstall or "")
       + lib.optionalString stdenv.hostPlatform.isLinux ''
-        ${patchSharedLibs}
-
         for dir in $out/rider/lib/ReSharperHost/linux-*; do
           rm -rf $dir/dotnet
           ln -s ${dotnetCorePackages.sdk_10_0-source}/share/dotnet $dir/dotnet
diff --git a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
index 75fafb24611b..58ffde3229b8 100644
--- a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
@@ -5,7 +5,6 @@
   jetbrains,
   jetbrains-libdbm,
   fsnotifier,
-  patchSharedLibs,
   python3,
   openssl,
   libxcrypt-legacy,
@@ -32,7 +31,7 @@ let
   };
   # update-script-end: urls
 in
-(jetbrains.mkJetBrainsProduct {
+jetbrains.mkJetBrainsProduct {
   inherit jetbrains-libdbm fsnotifier;
 
   pname = "rust-rover";
@@ -54,6 +53,8 @@ in
     else
       null;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       python3
@@ -79,10 +80,4 @@ in
       else
         [ lib.sourceTypes.binaryBytecode ];
   };
-}).overrideAttrs
-  (attrs: {
-    postFixup = ''
-      ${attrs.postFixup or ""}
-      ${patchSharedLibs}
-    '';
-  })
+}
