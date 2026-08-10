From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pureref: add updateScript
Date: Mon, 10 Aug 2026 10:20:15 +0000
Message-ID: <551084.patch.95609abe35a8@nixpkgs.nixlore.dev>
In-Reply-To: <551084@nixpkgs.nixlore.dev>
References: <551084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551084/commits/95609abe35a8baacb067c3940f0ac25294b9bf5e
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add passthru.updateScript for automated updates
- Switch source from .deb to .AppImage (Type 2)
- Add blockNetwork sandbox option
- Unset QT_STYLE_OVERRIDE to prevent unbundled plugins to not be found: "QApplication: invalid style override 'kvantum' passed, ignoring it. Available styles: Windows, Fusion"
- Set FONTCONFIG_FILE to the FHS path to resolve: "Fontconfig error: Cannot load default config file: No such file: (null) null config errors"
- Add lnk3 to maintainers
---
 pkgs/by-name/pu/pureref/package.nix | 75 ++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
index df1ef4af442f..2546855ac010 100644
--- a/pkgs/by-name/pu/pureref/package.nix
+++ b/pkgs/by-name/pu/pureref/package.nix
@@ -6,53 +6,92 @@
   curl,
   gnugrep,
   cacert,
-  dpkg,
+  writeShellScript,
+  blockNetwork ? false,
 }:
 let
+  pname = "pureref";
   version = "2.1.3";
-  deb =
-    runCommand "PureRef-${version}_x64"
+  homepage = "https://www.pureref.com";
+
+  kindCurl = ''curl -s -A "nixpkgs/Please contact maintainers if there is an issue"'';
+  downloadKeyCmd = ''${kindCurl} "${homepage}/download.php" | grep '%3D%3D' | cut -d '"' -f2'';
+  archiveUrl =
+    v: k: "${homepage}/files/build.php?build=LINUX64.Appimage&version=${v}&downloadKey=${k}";
+
+  src =
+    runCommand "PureRef-${version}.AppImage"
       {
         nativeBuildInputs = [
           curl
           gnugrep
           cacert
-          dpkg
         ];
-        outputHash = "sha256-7S0nnEwtGKKKNPZL2pb5Z8bKKB5eWvymSS2pQo9cJa0=";
-        outputHashMode = "recursive";
+        outputHash = "sha256-N5iyT/WFOFBZdfjHX6lZD2EqiOmTdYQEf2YIlN2o7/M=";
+        outputHashMode = "flat";
       }
       ''
-        key="$(curl -A 'nixpkgs/Please contact maintainer if there is an issue' "https://www.pureref.com/download.php" --silent | grep '%3D%3D' | cut -d '"' -f2)"
-        curl -L "https://www.pureref.com/files/build.php?build=LINUX64.deb&version=${version}&downloadKey=$key" --output $name.deb
-        dpkg-deb -x $name.deb $out
-        chmod 755 $out
+        key="$(${downloadKeyCmd})"
+        curl -L "${archiveUrl version "$key"}" --output $out
       '';
+
+  archive = appimageTools.extract { inherit pname version src; };
 in
 appimageTools.wrapType2 {
-  pname = "pureref";
-  inherit version;
+  inherit pname version src;
 
   nativeBuildInputs = [ makeWrapper ];
 
-  src = "${deb}/usr/bin/PureRef";
-
   extraInstallCommands = ''
     mv $out/bin/pureref $out/bin/PureRef
-    cp -r ${deb}/usr/share $out
-    wrapProgram $out/bin/PureRef --set QT_QPA_PLATFORM xcb
+    ln -s $out/bin/PureRef $out/bin/pureref
+    cp -r ${archive}/usr/share $out
+    wrapProgram $out/bin/PureRef \
+      --set QT_QPA_PLATFORM xcb \
+      --unset QT_STYLE_OVERRIDE \
+      --set FONTCONFIG_FILE /etc/fonts/fonts.conf
+  ''
+  + lib.optionalString blockNetwork ''
+    sed -i 's|--die-with-parent|--unshare-net\n --die-with-parent|' $out/bin/.PureRef-wrapped
+  '';
+
+  passthru.updateScript = writeShellScript "update-pureref" ''
+    set -eux
+    package_nix="${toString ./package.nix}"
+
+    echo "Fetching latest version..."
+    version=$(${kindCurl} "${homepage}/buildfinder.php" | sed -n 's/.*PureRef-\([0-9.]*\)_.*/\1/p')
+
+    if [ -z "$version" ]; then
+      echo "Failed to find version, contact nixpkgs maintainers"
+      exit 1
+    else
+      echo "Found new version: $version"
+    fi
+
+    echo "Computing hash..."
+    key=$(${downloadKeyCmd})
+    url="${archiveUrl "$version" "$key"}"
+    hash=$(nix-prefetch-url --type sha256 --name "PureRef-$version.AppImage" "$url")
+    sri=$(nix hash convert --hash-algo sha256 --to sri "$hash")
+
+    echo "Updating version in $package_nix to $version"
+    sed -i "s|version = \".*\"|version = \"$version\"|" "$package_nix"
+    echo "Updating hash in $package_nix to $sri"
+    sed -i "s|outputHash = \".*\"|outputHash = \"$sri\"|" "$package_nix"
   '';
 
   meta = {
     description = "Reference Image Viewer";
-    homepage = "https://www.pureref.com";
+    inherit homepage;
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       elnudev
       husjon
+      lnk3
     ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "PureRef";
+    mainProgram = "pureref";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
