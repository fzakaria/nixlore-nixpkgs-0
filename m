From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xxe-pe: drop
Date: Wed, 04 Nov 2026 02:44:14 +0000
Message-ID: <582966.patch.ce9d301effa4@nixpkgs.nixlore.dev>
In-Reply-To: <582966@nixpkgs.nixlore.dev>
References: <582966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582966/commits/ce9d301effa4b0f6693a10ead8c7d76f6a203d06
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxe-pe/package.nix | 87 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/xx/xxe-pe/package.nix

diff --git a/pkgs/by-name/xx/xxe-pe/package.nix b/pkgs/by-name/xx/xxe-pe/package.nix
deleted file mode 100644
index cbcaaa5dfbfe..000000000000
--- a/pkgs/by-name/xx/xxe-pe/package.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  unzip,
-  makeWrapper,
-  openjdk11,
-  makeDesktopItem,
-  icoutils,
-  config,
-  acceptLicense ? config.xxe-pe.acceptLicense or false,
-}:
-
-let
-  pkg_path = "$out/lib/xxe";
-
-  desktopItem = makeDesktopItem {
-    name = "XMLmind XML Editor Personal Edition";
-    exec = "xxe";
-    icon = "xxe";
-    desktopName = "xxe";
-    genericName = "XML Editor";
-    categories = [
-      "Development"
-      "IDE"
-      "TextEditor"
-      "Java"
-    ];
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "xxe-pe";
-  version = "10.2.0";
-
-  src =
-    assert
-      !acceptLicense
-      -> throw ''
-        You must accept the XMLmind XML Editor Personal Edition License at
-        https://www.xmlmind.com/xmleditor/license_xxe_perso.html
-        by setting nixpkgs config option `xxe-pe.acceptLicense = true;`
-        or by using `xxe-pe.override { acceptLicense = true; }` package.
-      '';
-    fetchurl {
-      url = "https://www.xmlmind.com/xmleditor/_download/xxe-perso-${
-        builtins.replaceStrings [ "." ] [ "_" ] version
-      }.zip";
-      sha256 = "sha256-JZ9nQwMrQL/1HKGwvXoWlnTx55ZK/UYjMJAddCtm0rw=";
-    };
-
-  nativeBuildInputs = [
-    unzip
-    makeWrapper
-    icoutils
-  ];
-
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -p "${pkg_path}"
-    mkdir -p "${pkg_path}" "$out/share/applications"
-    cp -a * "${pkg_path}"
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
-
-    icotool -x "${pkg_path}/bin/icon/xxe.ico"
-    ls
-    for f in xxe_*.png; do
-      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
-      mkdir -pv "$out/share/icons/hicolor/$res/apps"
-      mv "$f" "$out/share/icons/hicolor/$res/apps/xxe.png"
-    done;
-  '';
-
-  postFixup = ''
-    mkdir -p "$out/bin"
-    makeWrapper "${pkg_path}/bin/xxe" "$out/bin/xxe" \
-      --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
-  '';
-
-  meta = {
-    description = "Strictly validating, near WYSIWYG, XML editor with DocBook support";
-    homepage = "https://www.xmlmind.com/xmleditor/";
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1416ae981491..bc47f32dc5b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3276,6 +3276,7 @@ mapAliases {
   xtreemfs = throw "'xtreemfs' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-05
   xulrunner = throw "'xulrunner' has been renamed to/replaced by 'firefox-unwrapped'"; # Converted to throw 2025-10-27
   xwinmosaic = throw "'xwinmosaic' has been removed due to gtk2 dependence"; # Added 2026-08-04
+  xxe-pe = throw "'xxe-pe' has been removed, as it was unmaintained in nixpkgs, and will be discontinued after April 3, 2027: https://www.xmlmind.com/eol.html"; # Added 2026-11-04
   xxgdb = throw "'xxgdb' seems inactive and doesn't compile with glibc 2.42"; # Added 2025-09-28
   xxHash = warnAlias "'xxHash' has been renamed to 'xxhash'" xxhash; # Added 2026-02-12
   xzgv = throw "'xzgv' has been removed, as it depended on GTK 2. Consider using 'geeqie' or 'gthumb' instead."; # Added 2026-05-22
