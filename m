From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wasabiwallet: drop
Date: Fri, 16 Oct 2026 10:49:29 +0000
Message-ID: <574796.patch.82b13a92ba0d@nixpkgs.nixlore.dev>
In-Reply-To: <574796@nixpkgs.nixlore.dev>
References: <574796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574796/commits/82b13a92ba0de22cc53c801c4dc3acf38defd713
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasabiwallet/package.nix | 90 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wasabiwallet/package.nix

diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
deleted file mode 100644
index ff21488feeac..000000000000
--- a/pkgs/by-name/wa/wasabiwallet/package.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoPatchelfHook,
-  makeWrapper,
-  fetchurl,
-  makeDesktopItem,
-  copyDesktopItems,
-  lttng-ust_2_12,
-  fontconfig,
-  openssl,
-  libx11,
-  libsm,
-  libice,
-  zlib,
-}:
-
-let
-  # These libraries are dynamically loaded by the application,
-  # and need to be present in LD_LIBRARY_PATH
-  runtimeLibs = [
-    fontconfig.lib
-    openssl
-    (lib.getLib stdenv.cc.cc)
-    libx11
-    libice
-    libsm
-    zlib
-  ];
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wasabiwallet";
-  version = "2.7.1";
-
-  src = fetchurl {
-    url = "https://github.com/WalletWasabi/WalletWasabi/releases/download/v${finalAttrs.version}/Wasabi-${finalAttrs.version}-linux-x64.tar.gz";
-    sha256 = "sha256-o2e2NDG2aMrEYc/7x5iFex9oRlrQXeKIINuW80ZwWcI=";
-  };
-
-  dontBuild = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "wasabi";
-      exec = "wasabiwallet-desktop";
-      desktopName = "Wasabi";
-      genericName = "Bitcoin wallet";
-      comment = finalAttrs.meta.description;
-      categories = [
-        "Network"
-        "Utility"
-      ];
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-    copyDesktopItems
-  ];
-  buildInputs = runtimeLibs ++ [
-    lttng-ust_2_12
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt/${finalAttrs.pname} $out/bin
-
-    # The weird path is an upstream packaging error and could be fixed in the upcoming release
-    cp -Rv ./runner/work/WalletWasabi/WalletWasabi/build/linux-x64/* $out/opt/${finalAttrs.pname}
-
-    for nameMap in "wassabee:desktop" "wassabeed:daemon" "wcoordinator:coordinator" "wbackend:backend"; do
-      IFS=":" read -r filename wrappedname <<< "$nameMap"
-      makeWrapper "$out/opt/${finalAttrs.pname}/$filename" "$out/bin/${finalAttrs.pname}-$wrappedname" \
-        --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
-    done
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Privacy focused Bitcoin wallet";
-    homepage = "https://wasabiwallet.io/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.mit;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ mmahut ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35144bc58e93..aef11df88d72 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2761,6 +2761,7 @@ mapAliases {
   warp-plus = throw "'warp-plus' has been removed as it is unmaintained and broken"; # Added 2026-07-05
   warsow = throw "'warsow' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
   warsow-engine = throw "'warsow-engine' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
+  wasabiwallet = throw "'wasabiwallet' has been removed as it vendored ancient openssl and was unmaintained in nixpkgs. Consider using the upstream flake instead."; # Added 2026-10-16
   wasistlos = throw "'wasistlos' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Added 2026-04-13
   wasm3 = throw "'wasm3' has been removed as it is unmaintained upstream and has many known vulnerabilities"; # Added 2026-06-03
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_129;
