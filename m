From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-bin: build on macOS
Date: Wed, 25 Feb 2026 13:10:36 +0000
Message-ID: <494023.patch.2cdee4444964@nixpkgs.nixlore.dev>
In-Reply-To: <494023@nixpkgs.nixlore.dev>
References: <494023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494023/commits/2cdee4444964ecebc5dcdb1e81a89501da6bda68
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-bin/package.nix | 76 +++++++++++++++++++-------
 1 file changed, 57 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
index d8314e908541..1a9579045deb 100644
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ b/pkgs/by-name/re/renode-bin/package.nix
@@ -7,6 +7,7 @@
   autoPatchelfHook,
   makeWrapper,
   nix-update-script,
+  _7zz,
   glibcLocales,
   python3Packages,
   dotnetCorePackages,
@@ -53,22 +54,42 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "renode";
   version = "1.16.1";
 
-  src = fetchurl {
-    url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
-    hash = "sha256-YmKcqjMe1L1Ot6vhPuLkg0+8qnDeSS2zll+vpO3FaU8=";
-  };
+  src = fetchurl (
+    {
+      x86_64-linux = {
+        url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
+        hash = "sha256-YmKcqjMe1L1Ot6vhPuLkg0+8qnDeSS2zll+vpO3FaU8=";
+      };
+      aarch64-darwin = {
+        url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}-dotnet.osx-arm64-portable.dmg";
+        hash = "sha256-mbiuWJe4km7xeYaNOaUE/lKWVV3JyblzcY3fOrCRddk=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
+  );
 
   nativeBuildInputs = [
-    autoPatchelfHook
     makeWrapper
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ _7zz ];
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gtk-sharp-3_0
   ];
 
   strictDeps = true;
 
+  # The DMG extracts to Renode.app/; we want Contents/MacOS/ as the root
+  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "Renode.app/Contents/MacOS";
+
+  # The DMG uses APFS and contains symlinks that 7zz rejects by default
+  unpackCmd = lib.optionalString stdenv.hostPlatform.isDarwin "7zz x -snld $curSrc";
+
+  # The aarch64-darwin build is a self-contained .NET application;
+  # stripping corrupts the bundled runtime
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
   installPhase = ''
     runHook preInstall
 
@@ -77,21 +98,35 @@ stdenv.mkDerivation (finalAttrs: {
     mv * $out/libexec/renode
     mv .renode-root $out/libexec/renode
 
-    makeWrapper "$out/libexec/renode/renode" "$out/bin/renode" \
-      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_8_0 ]}" \
-      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
-      --prefix PYTHONPATH : "${pythonLibs}" \
+    renodePath="$out/libexec/renode"
+    wrapperArgs=(--prefix PYTHONPATH : "${pythonLibs}")
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Pre-extract the .NET single-file bundle at build time so nothing
+    # is written at runtime
+    bundleExtractDir=$out/libexec/renode/.dotnet-bundle
+    DOTNET_BUNDLE_EXTRACT_BASE_DIR=$bundleExtractDir \
+      $out/libexec/renode/renode --version > /dev/null 2>&1 || true
+    wrapperArgs+=(--set DOTNET_BUNDLE_EXTRACT_BASE_DIR "$bundleExtractDir")
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    renodePath="$renodePath:${lib.makeBinPath [ dotnetCorePackages.runtime_8_0 ]}"
+    wrapperArgs+=(
+      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
+      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}"
       --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
+    )
+  ''
+  + ''
+    makeWrapper "$out/libexec/renode/renode" "$out/bin/renode" \
+      --prefix PATH : "$renodePath" \
+      "''${wrapperArgs[@]}"
     makeWrapper "$out/libexec/renode/renode-test" "$out/bin/renode-test" \
-      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_8_0 ]}" \
-      --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
-      --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
-      --prefix PYTHONPATH : "${pythonLibs}" \
-      --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
+      --prefix PATH : "$renodePath:${python3Packages.python}/bin" \
+      "''${wrapperArgs[@]}"
 
     substituteInPlace "$out/libexec/renode/renode-test" \
-      --replace '$PYTHON_RUNNER' '${python3Packages.python}/bin/python3'
+      --replace-fail '$PYTHON_RUNNER' '${python3Packages.python}/bin/python3'
 
     runHook postInstall
   '';
@@ -106,6 +141,9 @@ stdenv.mkDerivation (finalAttrs: {
       otavio
       znaniye
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
   };
 })
