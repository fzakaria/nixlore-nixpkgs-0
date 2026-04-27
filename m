From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] pdfium-binaries: alias to pdfium
Date: Mon, 27 Apr 2026 04:31:54 +0000
Message-ID: <513864.patch.facc9c2b6fff@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/facc9c2b6fffbe56a7e2fcae059ab47d2c4d7b4c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfium-binaries/package.nix | 68 ---------------------
 pkgs/by-name/pd/pdfium-binaries/update.sh   | 33 ----------
 pkgs/top-level/aliases.nix                  |  2 +
 pkgs/top-level/all-packages.nix             |  2 -
 4 files changed, 2 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/by-name/pd/pdfium-binaries/package.nix
 delete mode 100755 pkgs/by-name/pd/pdfium-binaries/update.sh

diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
deleted file mode 100644
index 81400f4f8956..000000000000
--- a/pkgs/by-name/pd/pdfium-binaries/package.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  withV8 ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pdfium-binaries";
-  version = "7749";
-
-  src =
-    let
-      selectSystem =
-        attrs:
-        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-      system = selectSystem {
-        x86_64-linux = "linux-x64";
-        aarch64-linux = "linux-arm64";
-        aarch64-darwin = "mac-arm64";
-      };
-    in
-    fetchzip {
-      url = "https://github.com/bblanchon/pdfium-binaries/releases/download/chromium%2F${finalAttrs.version}/pdfium${lib.optionalString withV8 "-v8"}-${system}.tgz";
-      hash =
-        if withV8 then
-          selectSystem {
-            x86_64-linux = "sha256-I3JTNnqXpDHwl+sOS/AlPj4znG2OFIqRxtJNhXD+w6I=";
-            aarch64-linux = "sha256-PBkwxcjsqeEElNC+V74h4P1e508IB/zXjGoQuwK6Krk=";
-            aarch64-darwin = "sha256-DpoPHGaFkjfOa3tXItYLeJpTLfRXOrjlN/+eyPEcgOQ=";
-          }
-        else
-          selectSystem {
-            x86_64-linux = "sha256-0VaBPO4angdRqerquTjqizZWvGxrRP8k7DZXLw8Yqaw=";
-            aarch64-linux = "sha256-h7JJxmCg9GIaVMajNZb+AeClIeX8w9XWM2RYqGhPoUY=";
-            aarch64-darwin = "sha256-rJqrpCo+5bzqyUsRubGOsBZ8orV1dSuXfjADFJmxBOw=";
-          };
-      stripRoot = false;
-    };
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r . $out
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    description = "Binary distribution of PDFium";
-    homepage = "https://github.com/bblanchon/pdfium-binaries";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = [ ];
-    platforms = [
-      "aarch64-linux"
-      "aarch64-darwin"
-      "x86_64-linux"
-    ];
-  };
-})
diff --git a/pkgs/by-name/pd/pdfium-binaries/update.sh b/pkgs/by-name/pd/pdfium-binaries/update.sh
deleted file mode 100755
index 05957cc0d630..000000000000
--- a/pkgs/by-name/pd/pdfium-binaries/update.sh
+++ /dev/null
@@ -1,33 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
-
-set -eou pipefail
-
-latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/bblanchon/pdfium-binaries/releases/latest | jq -r '.tag_name | ltrimstr("chromium/")')
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; pdfium-binaries.version or (lib.getVersion pdfium-binaries)" | tr -d '"')
-
-echo "latest  version: $latestVersion"
-echo "current version: $currentVersion"
-
-if [[ "$latestVersion" == "$currentVersion" ]]; then
-    echo "package is up-to-date"
-    exit 0
-fi
-
-update-source-version pdfium-binaries $latestVersion || true
-
-for system in \
-    x86_64-linux \
-    aarch64-linux \
-    aarch64-darwin; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url --unpack $(nix-instantiate --eval -E "with import ./. {}; pdfium-binaries.src.url" --system "$system" | tr -d '"')))
-    update-source-version pdfium-binaries $latestVersion $hash --system=$system --ignore-same-version
-done
-
-for system in \
-    x86_64-linux \
-    aarch64-linux \
-    aarch64-darwin; do
-    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url --unpack $(nix-instantiate --eval -E "with import ./. {}; pdfium-binaries-v8.src.url" --system "$system" | tr -d '"')))
-    update-source-version pdfium-binaries-v8 $latestVersion $hash --system=$system --ignore-same-version
-done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 878f2c0e8a87..3af733e7325b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1931,6 +1931,8 @@ mapAliases {
   pdf2djvu = throw "pdf2djvu has been removed because it was broken and archived upstream"; # added 2025-12-06
   pdf4tcl = throw "'pdf4tcl' has been renamed to/replaced by 'tclPackages.pdf4tcl'"; # Converted to throw 2025-10-27
   pdf-quench = throw "'pdf-quench' has been removed as it was unmaintained upstream and depended on the outdated and vulnerable pypdf2"; # Added 2026-03-29
+  pdfium-binaries = warnAlias "'pdfium-binaries' has been renamed to 'pdfium'" pdfium; # Added 2026-08-23
+  pdfium-binaries-v8 = throw "'pdfium-binaries-v8' has been removed"; # Added 2026-08-23
   pdfslicer = throw "'pdfslicer' has been removed because it was broken and abandoned upstream"; # added 2026-03-26
   pds = warnAlias "'pds' has been renamed to 'bluesky-pds'" bluesky-pds; # Added 2025-08-20
   pdsadmin = warnAlias "'pdsadmin' has been renamed to 'bluesky-pdsadmin'" bluesky-pdsadmin; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f27507060819..3b3ca7842dee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2694,8 +2694,6 @@ with pkgs;
 
   pdfminer = with python3Packages; toPythonApplication pdfminer-six;
 
-  pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
-
   pdsh = callPackage ../tools/networking/pdsh {
     rsh = true; # enable internal rsh implementation
     ssh = openssh;
