From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] far2l: Enable plugins
Date: Sun, 28 Jun 2026 19:44:12 +0000
Message-ID: <536419.patch.5c6bbbe791ff@nixpkgs.nixlore.dev>
In-Reply-To: <536419@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419/commits/5c6bbbe791ff9e60e27e597679a7ca8450113f72
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable several new plugins
- Remove obsolete dependencies
- Add new dependencies
- Add experimental SDL backend

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fa/far2l/package.nix | 156 ++++++++++++++++++++++++++----
 1 file changed, 137 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 46f795747645..b2211bcff028 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -7,7 +7,6 @@
   cmake,
   ninja,
   pkg-config,
-  m4,
   perl,
   bash,
   xdg-utils,
@@ -16,28 +15,69 @@
   gzip,
   bzip2,
   gnutar,
-  p7zip,
   xz,
+
+  # Backend options
   withTTYX ? true,
   libx11,
   withGUI ? true,
   wxwidgets_3_2,
+  withSDL ? false, # SDL GUI (testing), disabled by default
+  SDL2,
+  harfbuzz,
+  fontconfig,
+  libxft,
   withUCD ? true,
   libuchardet,
 
-  # Plugins
+  # Plugins (all are enabled by default)
   withColorer ? true,
   spdlog,
   libxml2,
   withMultiArc ? true,
   libarchive,
-  pcre,
+
   withNetRocks ? true,
   openssl,
   libssh,
   samba,
   libnfs,
   neon,
+  gnutls,
+  libtasn1,
+  p11-kit,
+
+  withAWS ? true,
+  aws-sdk-cpp,
+  withImageViewer ? true,
+  imagemagick,
+  ffmpeg,
+  withADB ? true,
+  android-tools,
+  withMTP ? true,
+  libmtp,
+  libusb1,
+  withArclite ? true, # Archive support with custom 7z plugin
+  _7zz, # 7zip plugin (only used if withArclite is true)
+  withAlign ? true, # Align plugin
+  withAutowrap ? true, # Autowrap plugin
+  withTruncate ? true, # Truncate plugin
+  withCalc ? true, # Calculator plugin
+  withCompare ? true, # Compare files plugin
+  withDrawline ? true, # Draw line plugin
+  withEditcase ? true, # Change case plugin
+  withEditorcomp ? true, # Editor completion plugin
+  withFarftp ? true, # FTP client plugin
+  withFilecase ? true, # File case plugin
+  withIncsrch ? true, # Incremental search plugin
+  withInside ? true, # Inside plugin
+  withSimpleindent ? true, # Simple indent plugin
+  withTmppanel ? true, # Temporary panel plugin
+  withHexitor ? true, # Hex editor plugin
+  withOpenwith ? true, # Open with plugin
+  withEdsort ? true, # Editor sort plugin
+  withMemo ? true, # Memo plugin
+
   withPython ? false,
   python3Packages,
 }:
@@ -53,57 +93,125 @@ stdenv.mkDerivation rec {
     hash = "sha256-LP+agJrYxjH6vLAg6cJTU4/9jYGF9iaZzxA7hozDKNY=";
   };
 
+  patches = [
+    # Fix sudo helper stealing TTY input in mortal mode, see https://github.com/elfmz/far2l/issues/3425
+    (fetchpatch {
+      url = "https://github.com/elfmz/far2l/commit/d9f96544adf36d93de813f2f918b78a6f37c61e4.patch";
+      sha256 = "sha256-hkFunNxey7A47va8Rm0ZOknM0jPuuT9AL5nfXdssE8s=";
+    })
+  ];
+
+  postPatch = ''
+    chmod +x far2l/bootstrap/*.sh
+    patchShebangs far2l/bootstrap/view.sh
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
     pkg-config
-    m4
     perl
     makeWrapper
   ];
 
   buildInputs =
-    lib.optional withTTYX libx11
+    lib.optionals withSDL [
+      SDL2
+      harfbuzz
+      fontconfig
+      libxft
+    ]
+    # TTYX backend
+    ++ lib.optional withTTYX libx11
+    # WxWidgets backend
     ++ lib.optional withGUI wxwidgets_3_2
+    # UCD plugin
     ++ lib.optional withUCD libuchardet
+    # Colorer plugin
     ++ lib.optionals withColorer [
       spdlog
       libxml2
     ]
+    # MultiArc plugin
     ++ lib.optionals withMultiArc [
       libarchive
-      pcre
     ]
+    # NetRocks plugin
     ++ lib.optionals withNetRocks [
       openssl
       libssh
       libnfs
       neon
+      gnutls
+      libtasn1
+      p11-kit
+    ]
+    ++ lib.optional (withNetRocks && withAWS) aws-sdk-cpp
+    # Samba support for NetRocks (broken on darwin)
+    ++ lib.optional (withNetRocks && !stdenv.hostPlatform.isDarwin) samba
+    # ImageViewer plugin
+    ++ lib.optionals withImageViewer [
+      imagemagick
+      ffmpeg
+    ]
+    # ADB plugin
+    ++ lib.optional withADB android-tools
+    #  MTP plugin
+    ++ lib.optionals withMTP [
+      libmtp
+      libusb1
     ]
-    ++ lib.optional (withNetRocks && !stdenv.hostPlatform.isDarwin) samba # broken on darwin
+    # Python plugins support
     ++ lib.optionals withPython (
       with python3Packages;
       [
         python
         cffi
-        debugpy
         pcpp
       ]
     );
 
-  postPatch = ''
-    patchShebangs python/src/prebuild.sh
-    patchShebangs far2l/bootstrap/view.sh
-  '';
-
   cmakeFlags = [
-    (lib.cmakeBool "TTYX" withTTYX)
-    (lib.cmakeBool "USEWX" withGUI)
+    # Basic plugins (always enabled by default, but can be disabled)
+    (lib.cmakeBool "ALIGN" withAlign)
+    (lib.cmakeBool "AUTOWRAP" withAutowrap)
+    (lib.cmakeBool "TRUNCATE" withTruncate)
+    (lib.cmakeBool "CALC" withCalc)
+    (lib.cmakeBool "COMPARE" withCompare)
+    (lib.cmakeBool "DRAWLINE" withDrawline)
+    (lib.cmakeBool "EDITCASE" withEditcase)
+    (lib.cmakeBool "EDITORCOMP" withEditorcomp)
+    (lib.cmakeBool "FARFTP" withFarftp)
+    (lib.cmakeBool "FILECASE" withFilecase)
+    (lib.cmakeBool "INCSRCH" withIncsrch)
+    (lib.cmakeBool "INSIDE" withInside)
+    (lib.cmakeBool "SIMPLEINDENT" withSimpleindent)
+    (lib.cmakeBool "TMPPANEL" withTmppanel)
+    (lib.cmakeBool "HEXITOR" withHexitor)
+    (lib.cmakeBool "OPENWITH" withOpenwith)
+    (lib.cmakeBool "EDSORT" withEdsort)
+    (lib.cmakeBool "MEMO" withMemo)
+
+    # Additional plugins
     (lib.cmakeBool "USEUCD" withUCD)
     (lib.cmakeBool "COLORER" withColorer)
     (lib.cmakeBool "MULTIARC" withMultiArc)
     (lib.cmakeBool "NETROCKS" withNetRocks)
+    (lib.cmakeBool "AWS_S3" (withNetRocks && withAWS))
+    (lib.cmakeBool "IMAGEVIEWER" withImageViewer)
+    (lib.cmakeBool "ADB" withADB)
+    (lib.cmakeBool "MTP" withMTP)
     (lib.cmakeBool "PYTHON" withPython)
+    (lib.cmakeBool "ARCLITE" withArclite)
+
+    # Backend setup
+    (lib.cmakeBool "USESDL" withSDL)
+    (lib.cmakeBool "TTYX" withTTYX)
+    (lib.cmakeBool "USEWX" withGUI)
+  ]
+  ++ lib.optionals withMTP [
+    (lib.cmakeBool "MTP_SYSTEM_LIBUSB" true)
+    (lib.cmakeBool "MTP_SYSTEM_LIBMTP" true)
   ]
   ++ lib.optionals withPython [
     (lib.cmakeFeature "VIRTUAL_PYTHON" "python")
@@ -113,21 +221,31 @@ stdenv.mkDerivation rec {
   runtimeDeps = [
     unzip
     zip
-    p7zip
     xz
     gzip
     bzip2
     gnutar
-  ];
+  ]
+  # Tools for ADB plugin
+  ++ lib.optional withADB android-tools;
 
   postInstall = ''
     wrapProgram $out/bin/far2l \
       --prefix PATH : ${lib.makeBinPath runtimeDeps} \
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+  ''
+  # Link 7z plugin if Arclite is enabled
+  + lib.optionalString withArclite ''
+    # Link 7z plugin
+    echo "Linking 7z libraries..."
+    mkdir -p $out/lib/far2l/Plugins/arclite/plug/
+    for file in ${_7zz.lib}/lib/*; do
+      ln -sf "$file" "$out/lib/far2l/Plugins/arclite/plug/"
+    done
   '';
 
   meta = {
-    description = "Linux port of FAR Manager v2, a program for managing files and archives in Windows operating systems";
+    description = "Linux port of FAR Manager v2 with enhanced plugin support";
     homepage = "https://github.com/elfmz/far2l";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ smakarov ];
