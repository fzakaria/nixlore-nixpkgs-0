From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsql-tools: 2.1.0 -> 3.7.4
Date: Sat, 17 Oct 2026 01:27:08 +0000
Message-ID: <575069.patch.5dd090a27dec@nixpkgs.nixlore.dev>
In-Reply-To: <575069@nixpkgs.nixlore.dev>
References: <575069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575069/commits/5dd090a27dece7e52c672e7e38239450c5fe02c6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsql-tools/package.nix | 45 ++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index 629482dc9051..b6fc51cbe2a7 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -5,27 +5,31 @@
   autoPatchelfHook,
   libxcrypt-legacy,
   makeBinaryWrapper,
+  openssl,
   pgsql-tools,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgsql-tools";
-  version = "2.1.0";
+  version = "3.7.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl (
     let
       sources = {
         x86_64-linux = {
           url = "https://github.com/microsoft/pgsql-tools/releases/download/v${finalAttrs.version}/pgsqltoolsservice-linux-x64.tar.gz";
-          hash = "sha256-dN7+LJCUwb39ypuJV4p3jUHNGAPaObN4aZvsOHIpmkQ=";
+          hash = "sha256-VGJ6loN2PsbH2Nxvyy73Ewa7oejrOIUbdSGYBCEpUmA=";
         };
         aarch64-linux = {
           url = "https://github.com/microsoft/pgsql-tools/releases/download/v${finalAttrs.version}/pgsqltoolsservice-linux-arm64.tar.gz";
-          hash = "sha256-rD8jymGdM1RDGDbrKu6E7xoWtSMRNuc2ngCmR+sHgQI=";
+          hash = "sha256-kpmjXYNVJ6QZahpACtLZOLi/DxJF6f66Sqo2Lu4CSlY=";
         };
         aarch64-darwin = {
           url = "https://github.com/microsoft/pgsql-tools/releases/download/v${finalAttrs.version}/pgsqltoolsservice-osx-arm64.tar.gz";
-          hash = "sha256-tpabEKB1kqse7D58FsP/9jywk+vgAAvptL9MadwxWg8=";
+          hash = "sha256-7qo/cS043I9nXkfWmzMYpD9UY9ovFuqMeddb43RnG6o=";
         };
       };
     in
@@ -42,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libxcrypt-legacy
     (lib.getLib stdenv.cc.cc)
+    openssl
   ];
 
   dontBuild = true;
@@ -54,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 ossdbtoolsservice_main $out/lib/pgsql-tools/ossdbtoolsservice_main
     cp -r _internal $out/lib/pgsql-tools/
 
+    # nixpkgs CPython exports _PYTHON_SYSCONFIGDATA_NAME and _PYTHON_HOST_PLATFORM in any shell with python3
     makeBinaryWrapper $out/lib/pgsql-tools/ossdbtoolsservice_main $out/bin/ossdbtoolsservice_main \
       ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
@@ -61,11 +67,42 @@ stdenv.mkDerivation (finalAttrs: {
           (lib.getLib stdenv.cc.cc)
         ]
       }"''} \
+      --unset _PYTHON_SYSCONFIGDATA_NAME \
+      --unset _PYTHON_HOST_PLATFORM \
       --chdir $out/lib/pgsql-tools
 
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    pushd $out/lib/pgsql-tools/_internal
+
+    rm libssl.so.3 libcrypto.so.3
+
+    for vendored in psycopg_binary.libs/libssl-*.so.3 psycopg_binary.libs/libcrypto-*.so.3; do
+      name=$(basename "$vendored")
+      for so in psycopg_binary.libs/*.so*; do
+        if patchelf --print-needed "$so" | grep -qxF "$name"; then
+          patchelf --replace-needed "$name" "''${name%%-*}.so.3" "$so"
+        fi
+      done
+      rm "$vendored" "$name"
+    done
+
+    popd
+  '';
+
+  dontAutoPatchelf = true;
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    autoPatchelf $out/lib/pgsql-tools/_internal
+
+    patchelf --page-size 2097152 \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath $out/lib/pgsql-tools/_internal \
+      $out/lib/pgsql-tools/ossdbtoolsservice_main
+  '';
+
   doInstallCheck = true;
 
   passthru = {
