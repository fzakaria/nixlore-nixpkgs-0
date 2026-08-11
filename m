From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] jetbrains.clion,rider,rust-rover: migrate common fixups to hook
Date: Tue, 11 Aug 2026 06:53:51 +0000
Message-ID: <551369.patch.e7c7b883ae12@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/e7c7b883ae12fd0ccfeaa98fdb8aa39bbc7e9ebe
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 28 ++++-----------
 .../editors/jetbrains/hooks/shared-libs.nix   | 34 +++++++++++++++++++
 .../editors/jetbrains/ides/clion.nix          |  8 ++---
 .../editors/jetbrains/ides/rider.nix          |  5 ++-
 .../editors/jetbrains/ides/rust-rover.nix     | 13 +++----
 5 files changed, 48 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/applications/editors/jetbrains/hooks/shared-libs.nix

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 14852a92197d..855cbcdef379 100644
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
@@ -34,8 +15,11 @@ in
   };
   mkJetBrainsSource = callPackage ./source/build.nix { };
 
+  # Hooks
+  sharedLibsHook = callPackage ./hooks/shared-libs.nix { };
+
   # Sorted alphabetically. Deprecated products and aliases are at the very end.
-  clion = callPackage ./ides/clion.nix { inherit patchSharedLibs; };
+  clion = callPackage ./ides/clion.nix { };
   datagrip = callPackage ./ides/datagrip.nix { };
   dataspell = callPackage ./ides/dataspell.nix { };
   gateway = callPackage ./ides/gateway.nix { };
@@ -46,9 +30,9 @@ in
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
diff --git a/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
new file mode 100644
index 000000000000..9d5f66bafc17
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/hooks/shared-libs.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  patchelf,
+}:
+makeSetupHook
+  {
+    name = "shared-libs-hook";
+    propagatedBuildInputs = [ patchelf ];
+    meta = {
+      description = "Setup hook that rewrites sonames in libraries bundled with JetBrains IDEs";
+      teams = [ lib.teams.jetbrains ];
+    };
+  }
+  (
+    builtins.toFile "shared-libs-hook.sh" ''
+      jetbrainsPatchSharedLibs() {
+        ls -d \
+          $out/*/bin/*/linux/*/lib/liblldb.so \
+          $out/*/bin/*/linux/*/lib/python3.*/lib-dynload/* \
+          $out/*/plugins/*/bin/*/linux/*/lib/liblldb.so \
+          $out/*/plugins/*/bin/*/linux/*/lib/python3.*/lib-dynload/* |
+        xargs patchelf \
+          --replace-needed libssl.so.10 libssl.so \
+          --replace-needed libssl.so.1.1 libssl.so \
+          --replace-needed libcrypto.so.10 libcrypto.so \
+          --replace-needed libcrypto.so.1.1 libcrypto.so \
+          --replace-needed libcrypt.so.1 libcrypt.so \
+          ${lib.optionalString stdenv.hostPlatform.isAarch "--replace-needed libxml2.so.2 libxml2.so"}
+      }
+      preFixupHooks+=(jetbrainsPatchSharedLibs)
+    ''
+  )
diff --git a/pkgs/applications/editors/jetbrains/ides/clion.nix b/pkgs/applications/editors/jetbrains/ides/clion.nix
index a40cdf05ea6c..8212c8539a66 100644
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
@@ -52,6 +51,8 @@ in
 
   jdk = jetbrains.jdk-no-jcef;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       python3
@@ -92,9 +93,4 @@ in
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
index df95da9271e1..54f6d13a08d7 100644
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
@@ -55,6 +54,8 @@ in
 
   jdk = jetbrains.jdk-no-jcef;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+
   # TODO: Some of these dependencies should probably also be added on Darwin - however it seems that JetBrains bundles them all? Unclear.
   #       Somebody with a Darwin machine should investigate this.
   buildInputs =
@@ -99,8 +100,6 @@ in
     postInstall =
       (attrs.postInstall or "")
       + lib.optionalString stdenv.hostPlatform.isLinux ''
-        ${patchSharedLibs}
-
         for dir in $out/rider/lib/ReSharperHost/linux-*; do
           rm -rf $dir/dotnet
           ln -s ${dotnetCorePackages.sdk_10_0-source}/share/dotnet $dir/dotnet
diff --git a/pkgs/applications/editors/jetbrains/ides/rust-rover.nix b/pkgs/applications/editors/jetbrains/ides/rust-rover.nix
index 081d90fb479a..77e81c1f9732 100644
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
@@ -49,6 +48,8 @@ in
 
   jdk = jetbrains.jdk-no-jcef;
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ jetbrains.sharedLibsHook ];
+
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       python3
@@ -74,10 +75,4 @@ in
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
