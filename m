From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] citrix_workspace: migrate to by-name
Date: Tue, 09 Jun 2026 15:18:05 +0000
Message-ID: <529980.patch.6d82d0dbab6e@nixpkgs.nixlore.dev>
In-Reply-To: <529980@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980/commits/6d82d0dbab6e1c74b69943cf3adc7f8638e09847
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove old packages and migrate to by-name structure.
---
 .../remote/citrix-workspace/default.nix       |  13 -
 .../remote/citrix-workspace/generic.nix       | 438 ------------------
 .../remote/citrix-workspace/sources.nix       |  34 --
 pkgs/by-name/ci/citrix_workspace/package.nix  | 434 +++++++++++++++++
 pkgs/top-level/aliases.nix                    |   5 +-
 pkgs/top-level/all-packages.nix               |   5 -
 6 files changed, 437 insertions(+), 492 deletions(-)
 delete mode 100644 pkgs/applications/networking/remote/citrix-workspace/default.nix
 delete mode 100644 pkgs/applications/networking/remote/citrix-workspace/generic.nix
 delete mode 100644 pkgs/applications/networking/remote/citrix-workspace/sources.nix
 create mode 100644 pkgs/by-name/ci/citrix_workspace/package.nix

diff --git a/pkgs/applications/networking/remote/citrix-workspace/default.nix b/pkgs/applications/networking/remote/citrix-workspace/default.nix
deleted file mode 100644
index 22b7ea21154e..000000000000
--- a/pkgs/applications/networking/remote/citrix-workspace/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ lib, callPackage }:
-
-# For detailed information about the Citrix source-tarball, please refer to the OEM
-# reference guide: https://developer-docs.citrix.com/en-us/citrix-workspace-app-for-linux/citrix-workspace-app-for-linux-oem-reference-guide
-
-let
-  supportedVersions = callPackage ./sources.nix { };
-
-  toAttrName = x: "citrix_workspace_${builtins.replaceStrings [ "." ] [ "_" ] x}";
-in
-lib.mapAttrs' (
-  attr: versionInfo: lib.nameValuePair (toAttrName attr) (callPackage ./generic.nix versionInfo)
-) supportedVersions
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
deleted file mode 100644
index 610c8ed4aea9..000000000000
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ /dev/null
@@ -1,438 +0,0 @@
-{
-  lib,
-  stdenv,
-  requireFile,
-  makeWrapper,
-  autoPatchelfHook,
-  wrapGAppsHook3,
-  alsa-lib,
-  atk,
-  cacert,
-  cairo,
-  dconf,
-  enchant,
-  file,
-  fontconfig,
-  freetype,
-  fuse3,
-  gdk-pixbuf,
-  glib,
-  glib-networking,
-  gnome2,
-  gst_all_1,
-  gtk2,
-  gtk2-x11,
-  gtk3,
-  gtk_engines,
-  harfbuzzFull,
-  heimdal,
-  hyphen,
-  krb5,
-  lcms2,
-  libGL,
-  libappindicator-gtk3,
-  libcanberra-gtk3,
-  libcap,
-  libcxx,
-  libfaketime,
-  libgbm,
-  libinput,
-  libjpeg8,
-  libjson,
-  libmanette,
-  libnotify,
-  libpng12,
-  libpulseaudio,
-  libredirect,
-  libseccomp,
-  libsecret,
-  libsoup_3,
-  libvorbis,
-  libxml2_13,
-  libxslt,
-  llvmPackages,
-  more,
-  nspr,
-  nss,
-  opencv4,
-  pango,
-  pcsclite,
-  sane-backends,
-  speex,
-  symlinkJoin,
-  systemd,
-  tzdata,
-  which,
-  woff2,
-  webkitgtk_4_1,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxmu,
-  libxinerama,
-  libxfixes,
-  libxext,
-  libxaw,
-  libx11,
-  xprop,
-  xdpyinfo,
-  libxcb,
-  x264,
-  zlib,
-
-  homepage,
-  version,
-  hash,
-
-  extraCerts ? [ ],
-}:
-
-let
-  gstPackages = [
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-vaapi
-  ];
-
-  gstPluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPackages;
-
-  fuse3' = symlinkJoin {
-    name = "fuse3-backwards-compat";
-    paths = [ (lib.getLib fuse3) ];
-    postBuild = ''
-      ln -sf $out/lib/libfuse3.so.3.* $out/lib/libfuse3.so.3
-    '';
-  };
-
-  opencv4' = symlinkJoin {
-    name = "opencv4-compat";
-    paths = [ opencv4 ];
-    postBuild = ''
-      for so in ${opencv4}/lib/*.so; do
-        ln -s "$so" $out/lib/$(basename "$so").410 || true
-      done
-    '';
-  };
-
-in
-
-stdenv.mkDerivation rec {
-  pname = "citrix-workspace";
-  inherit version;
-
-  src = requireFile rec {
-    name = "linuxx64-${version}.tar.gz";
-    sha256 = hash;
-
-    message = ''
-      In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
-      the 64-bit binaries, .tar.gz from:
-
-      ${homepage}
-
-      (if you do not find version ${version} there, try at
-      https://www.citrix.com/downloads/workspace-app/)
-
-      Once you have downloaded the file, please use the following command and re-run the
-      installation:
-
-      nix-prefetch-url file://$PWD/${name}
-    '';
-  };
-
-  dontBuild = true;
-  dontConfigure = true;
-  strictDeps = true;
-  __structuredAttrs = true;
-  sourceRoot = ".";
-  preferLocalBuild = true;
-  passthru.icaroot = "${placeholder "out"}/opt/citrix-icaclient";
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    file
-    libfaketime
-    makeWrapper
-    more
-    which
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    alsa-lib
-    atk
-    cairo
-    dconf
-    enchant
-    fontconfig
-    freetype
-    fuse3'
-    gdk-pixbuf
-    glib-networking
-    gnome2.gtkglext
-    gtk2
-    gtk2-x11
-    gtk3
-    gtk_engines
-    harfbuzzFull
-    heimdal
-    hyphen
-    krb5
-    lcms2
-    libGL
-    libcanberra-gtk3
-    libcap
-    libcxx
-    libgbm
-    libinput
-    libjpeg8
-    libjson
-    libmanette
-    libnotify
-    libpng12
-    libpulseaudio
-    libseccomp
-    libsecret
-    libsoup_3
-    libvorbis
-    libxml2_13
-    libxslt
-    llvmPackages.libunwind
-    nspr
-    nss
-    opencv4'
-    pango
-    pcsclite
-    sane-backends
-    speex
-    stdenv.cc.cc
-    (lib.getLib systemd)
-    woff2
-    webkitgtk_4_1
-    libxscrnsaver
-    libxaw
-    libxmu
-    libxtst
-    x264
-    zlib
-  ]
-  ++ gstPackages;
-
-  runtimeDependencies = [
-    glib
-    glib-networking
-    libappindicator-gtk3
-    libGL
-    pcsclite
-
-    libx11
-    libxscrnsaver
-    libxext
-    libxfixes
-    libxinerama
-    libxmu
-    libxrender
-    libxtst
-    libxcb
-    xdpyinfo
-    xprop
-  ];
-
-  installPhase =
-    let
-      isSelfservice = program: (builtins.match "selfservice(.*)" program) != null;
-      isWfica = program: (builtins.match "wfica(.*)" program) != null;
-
-      icaFlag =
-        program:
-        if isSelfservice program then
-          "--icaroot"
-        else if isWfica program then
-          null
-        else
-          "-icaroot";
-
-      ldLibraryPath =
-        program:
-        lib.concatStringsSep ":" (
-          lib.optional (isWfica program) "$ICAInstDir"
-          ++ [
-            "$ICAInstDir/lib"
-            "${lib.getLib webkitgtk_4_1}/lib/webkit2gtk-4.1/injected-bundle"
-            # HdxRtcEngine loads libpulse.so.0 with dlopen, so autoPatchelf
-            # cannot discover it from ELF dependencies.
-            "${lib.getLib libpulseaudio}/lib"
-          ]
-        );
-
-      # Only the ICA engine needs the top-level client directory on the library
-      # path. Leaving it enabled for UI helpers exposes Citrix's session-only
-      # libproxy.so to the embedded web stack, which then fails to resolve CGP
-      # symbols.
-      wrapperArgs =
-        program:
-        lib.concatStringsSep " \\\n          " (
-          lib.optional (icaFlag program != null) ''--add-flags "${icaFlag program} $ICAInstDir"''
-          ++ [
-            ''--set ICAROOT "$ICAInstDir"''
-            ''--prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"''
-            ''--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${gstPluginPath}"''
-            ''--prefix LD_LIBRARY_PATH : "${ldLibraryPath program}"''
-            ''--set LD_PRELOAD "${libredirect}/lib/libredirect.so ${lib.getLib pcsclite}/lib/libpcsclite.so"''
-            ''--set NIX_REDIRECTS "/usr/share/zoneinfo=${tzdata}/share/zoneinfo:/etc/zoneinfo=${tzdata}/share/zoneinfo:/etc/timezone=$ICAInstDir/timezone"''
-          ]
-        );
-
-      wrap = program: ''
-        wrapProgram $out/opt/citrix-icaclient/${program} \
-          ${wrapperArgs program}
-      '';
-
-      wrapLink = program: ''
-        ${wrap program}
-        ln -sf $out/opt/citrix-icaclient/${program} $out/bin/${baseNameOf program}
-      '';
-
-      makeBinWrapper = program: wrapperName: ''
-        makeWrapper $out/opt/citrix-icaclient/${program} $out/bin/${wrapperName} \
-          ${wrapperArgs program}
-      '';
-
-      copyCert = path: ''
-        cp -v ${path} $out/opt/citrix-icaclient/keystore/cacerts/${baseNameOf path}
-      '';
-
-      mkWrappers = lib.concatMapStringsSep "\n";
-
-      toWrap = [
-        "adapter"
-        "selfservice"
-        "util/configmgr"
-        "util/conncenter"
-        "util/ctx_rehash"
-        "util/ctxwebhelper"
-      ];
-    in
-    ''
-      runHook preInstall
-
-      mkdir -p $out/{bin,share/applications}
-      export ICAInstDir="$out/opt/citrix-icaclient"
-      export HOME=$(mktemp -d)
-
-      # Run upstream installer in the store-path.
-      sed -i \
-        -e 's,^ANSWER="",ANSWER="$INSTALLER_YES",g' \
-        -e 's,/bin/true,true,g' \
-        -e 's, -C / , -C . ,g' \
-        -e 's,^[[:space:]]*install_deviceTrust "\$ICAInstDir",      :,' \
-        -e 's,^[[:space:]]*install_EPA_with_prompt "\$ICAInstDir",      :,' \
-        -e 's,^[[:space:]]*install_fido2Service "\$CDSourceDir" "\$ICAInstDir",  :,' \
-        ./linuxx64/hinst
-      source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
-      faketime -f "$source_date" ${stdenv.shell} linuxx64/hinst CDROM "$(pwd)"
-
-      # The GCC 11 package line links against libsoup 3 and WebKitGTK 4.1, but
-      # the tarball still contains the legacy WebKitGTK 4.0 bundle.
-      rm -rf "$ICAInstDir/Webkit2gtk4.0"
-
-      if [ -f "$ICAInstDir/util/setlog" ]; then
-        chmod +x "$ICAInstDir/util/setlog"
-        ln -sf "$ICAInstDir/util/setlog" "$out/bin/citrix-setlog"
-      fi
-      ${mkWrappers wrapLink toWrap}
-      ${makeBinWrapper "wfica" "wfica"}
-      ${mkWrappers wrap [
-        "PrimaryAuthManager"
-        "ServiceRecord"
-        "AuthManagerDaemon"
-      ]}
-
-      ln -sf $ICAInstDir/util/storebrowse $out/bin/storebrowse
-
-      # As explained in https://wiki.archlinux.org/index.php/Citrix#Security_Certificates
-      echo "Expanding certificates..."
-      pushd "$ICAInstDir/keystore/cacerts"
-      awk 'BEGIN {c=0;} /BEGIN CERT/{c++} { print > "cert." c ".pem"}' \
-        < ${cacert}/etc/ssl/certs/ca-bundle.crt
-      popd
-
-      ${mkWrappers copyCert extraCerts}
-
-      # We support only Gstreamer 1.0
-      rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so} || true
-      ln -sf $ICAInstDir/util/gst_play1.0 $ICAInstDir/util/gst_play
-      ln -sf $ICAInstDir/util/gst_read1.0 $ICAInstDir/util/gst_read
-      # `hinst` disables multimedia when it cannot link into FHS plugin
-      # directories. In Nix we provide the plugin path via wrappers instead.
-      sed -i 's/^MultiMedia=Off$/MultiMedia=On/' "$ICAInstDir/config/module.ini"
-
-      echo "We arbitrarily set the timezone to UTC. No known consequences at this point."
-      echo UTC > "$ICAInstDir/timezone"
-
-      echo "Patch .desktop files."
-      for desktop in "$ICAInstDir"/desktop/*.desktop; do
-        sed -i \
-          -e "s#/opt/Citrix/ICAClient#$ICAInstDir#g" \
-          "$desktop"
-
-        case "$(basename "$desktop")" in
-          citrixapp.desktop)
-            sed -i \
-              -e "s#^TryExec=.*#TryExec=$out/bin/selfservice#" \
-              -e "s#^Exec=.*#Exec=$out/bin/selfservice %u#" \
-              "$desktop"
-            ;;
-          citrixweb.desktop | ctxaadsso.desktop | fido2_llt.desktop | receiver.desktop | receiver_fido2.desktop)
-            sed -i \
-              -e "s#^TryExec=.*#TryExec=$out/bin/ctxwebhelper#" \
-              -e "s#^Exec=.*#Exec=$out/bin/ctxwebhelper %u#" \
-              "$desktop"
-            ;;
-          selfservice.desktop)
-            sed -i \
-              -e "s#^TryExec=.*#TryExec=$out/bin/selfservice#" \
-              -e "s#^Exec=.*#Exec=$out/bin/selfservice#" \
-              "$desktop"
-            ;;
-          wfica.desktop)
-            sed -i \
-              -e "s#^TryExec=.*#TryExec=$out/bin/adapter#" \
-              -e "s#^Exec=.*#Exec=$out/bin/adapter %f#" \
-              "$desktop"
-            ;;
-        esac
-      done
-
-      echo "Copy .desktop files."
-      cp $out/opt/citrix-icaclient/desktop/* $out/share/applications/
-
-      runHook postInstall
-    '';
-
-  # Make sure that `autoPatchelfHook` is executed before
-  # running `ctx_rehash`.
-  dontAutoPatchelf = true;
-  postFixup = ''
-    addAutoPatchelfSearchPath "$out/opt/citrix-icaclient/lib"
-    autoPatchelf -- "$out"
-
-    $out/opt/citrix-icaclient/util/ctx_rehash
-  '';
-
-  meta = {
-    license = lib.licenses.unfree;
-    description = "Citrix Workspace";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      khaneliman
-      flacks
-    ];
-    inherit homepage;
-  };
-}
diff --git a/pkgs/applications/networking/remote/citrix-workspace/sources.nix b/pkgs/applications/networking/remote/citrix-workspace/sources.nix
deleted file mode 100644
index 26451a47965b..000000000000
--- a/pkgs/applications/networking/remote/citrix-workspace/sources.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib }:
-
-let
-  mkVersionInfo =
-    _:
-    {
-      major,
-      minor,
-      patch,
-      hash,
-      suffix,
-      homepage,
-    }:
-    {
-      inherit hash homepage;
-      version = "${major}.${minor}.${patch}.${suffix}";
-    };
-
-  # Attribute-set with all actively supported versions of the Citrix workspace app
-  # for Linux.
-  #
-  # The latest versions can be found at https://www.citrix.com/downloads/workspace-app/linux/
-  supportedVersions = lib.mapAttrs mkVersionInfo {
-    "26.04.0" = {
-      major = "26";
-      minor = "04";
-      patch = "0";
-      hash = "1hp6ax0ix3id94njd43a35af3ydlb6sqwvbbabd5xp8d511m695f";
-      suffix = "73";
-      homepage = "https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html";
-    };
-  };
-in
-supportedVersions
diff --git a/pkgs/by-name/ci/citrix_workspace/package.nix b/pkgs/by-name/ci/citrix_workspace/package.nix
new file mode 100644
index 000000000000..7b1f996bfcf2
--- /dev/null
+++ b/pkgs/by-name/ci/citrix_workspace/package.nix
@@ -0,0 +1,434 @@
+{
+  lib,
+  stdenv,
+  requireFile,
+  makeWrapper,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  alsa-lib,
+  atk,
+  cacert,
+  cairo,
+  dconf,
+  enchant,
+  file,
+  fontconfig,
+  freetype,
+  fuse3,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gnome2,
+  gst_all_1,
+  gtk2,
+  gtk2-x11,
+  gtk3,
+  gtk_engines,
+  harfbuzzFull,
+  heimdal,
+  hyphen,
+  krb5,
+  lcms2,
+  libGL,
+  libappindicator-gtk3,
+  libcanberra-gtk3,
+  libcap,
+  libcxx,
+  libfaketime,
+  libgbm,
+  libinput,
+  libjpeg8,
+  libjson,
+  libmanette,
+  libnotify,
+  libpng12,
+  libpulseaudio,
+  libredirect,
+  libseccomp,
+  libsecret,
+  libsoup_3,
+  libvorbis,
+  libxml2_13,
+  libxslt,
+  llvmPackages,
+  more,
+  nspr,
+  nss,
+  opencv4,
+  pango,
+  pcsclite,
+  sane-backends,
+  speex,
+  symlinkJoin,
+  systemd,
+  tzdata,
+  which,
+  woff2,
+  webkitgtk_4_1,
+  libxtst,
+  libxscrnsaver,
+  libxrender,
+  libxmu,
+  libxinerama,
+  libxfixes,
+  libxext,
+  libxaw,
+  libx11,
+  xprop,
+  xdpyinfo,
+  libxcb,
+  x264,
+  zlib,
+
+  extraCerts ? [ ],
+}:
+
+let
+  gstPackages = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-vaapi
+  ];
+
+  gstPluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPackages;
+
+  fuse3' = symlinkJoin {
+    name = "fuse3-backwards-compat";
+    paths = [ (lib.getLib fuse3) ];
+    postBuild = ''
+      ln -sf $out/lib/libfuse3.so.3.* $out/lib/libfuse3.so.3
+    '';
+  };
+
+  opencv4' = symlinkJoin {
+    name = "opencv4-compat";
+    paths = [ opencv4 ];
+    postBuild = ''
+      for so in ${opencv4}/lib/*.so; do
+        ln -s "$so" $out/lib/$(basename "$so").410 || true
+      done
+    '';
+  };
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "citrix-workspace";
+  version = "26.04.0.73";
+
+  src = requireFile rec {
+    name = "linuxx64-${version}.tar.gz";
+    sha256 = "1hp6ax0ix3id94njd43a35af3ydlb6sqwvbbabd5xp8d511m695f";
+
+    message = ''
+      In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
+      the 64-bit binaries, .tar.gz from:
+
+      https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html
+
+      (if you do not find version ${version} there, try at
+      https://www.citrix.com/downloads/workspace-app/)
+
+      Once you have downloaded the file, please use the following command and re-run the
+      installation:
+
+      nix-prefetch-url file://$PWD/${name}
+    '';
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+  sourceRoot = ".";
+  preferLocalBuild = true;
+  passthru.icaroot = "${placeholder "out"}/opt/citrix-icaclient";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    file
+    libfaketime
+    makeWrapper
+    more
+    which
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    alsa-lib
+    atk
+    cairo
+    dconf
+    enchant
+    fontconfig
+    freetype
+    fuse3'
+    gdk-pixbuf
+    glib-networking
+    gnome2.gtkglext
+    gtk2
+    gtk2-x11
+    gtk3
+    gtk_engines
+    harfbuzzFull
+    heimdal
+    hyphen
+    krb5
+    lcms2
+    libGL
+    libcanberra-gtk3
+    libcap
+    libcxx
+    libgbm
+    libinput
+    libjpeg8
+    libjson
+    libmanette
+    libnotify
+    libpng12
+    libpulseaudio
+    libseccomp
+    libsecret
+    libsoup_3
+    libvorbis
+    libxml2_13
+    libxslt
+    llvmPackages.libunwind
+    nspr
+    nss
+    opencv4'
+    pango
+    pcsclite
+    sane-backends
+    speex
+    stdenv.cc.cc
+    (lib.getLib systemd)
+    woff2
+    webkitgtk_4_1
+    libxscrnsaver
+    libxaw
+    libxmu
+    libxtst
+    x264
+    zlib
+  ]
+  ++ gstPackages;
+
+  runtimeDependencies = [
+    glib
+    glib-networking
+    libappindicator-gtk3
+    libGL
+    pcsclite
+
+    libx11
+    libxscrnsaver
+    libxext
+    libxfixes
+    libxinerama
+    libxmu
+    libxrender
+    libxtst
+    libxcb
+    xdpyinfo
+    xprop
+  ];
+
+  installPhase =
+    let
+      isSelfservice = program: (builtins.match "selfservice(.*)" program) != null;
+      isWfica = program: (builtins.match "wfica(.*)" program) != null;
+
+      icaFlag =
+        program:
+        if isSelfservice program then
+          "--icaroot"
+        else if isWfica program then
+          null
+        else
+          "-icaroot";
+
+      ldLibraryPath =
+        program:
+        lib.concatStringsSep ":" (
+          lib.optional (isWfica program) "$ICAInstDir"
+          ++ [
+            "$ICAInstDir/lib"
+            "${lib.getLib webkitgtk_4_1}/lib/webkit2gtk-4.1/injected-bundle"
+            # HdxRtcEngine loads libpulse.so.0 with dlopen, so autoPatchelf
+            # cannot discover it from ELF dependencies.
+            "${lib.getLib libpulseaudio}/lib"
+          ]
+        );
+
+      # Only the ICA engine needs the top-level client directory on the library
+      # path. Leaving it enabled for UI helpers exposes Citrix's session-only
+      # libproxy.so to the embedded web stack, which then fails to resolve CGP
+      # symbols.
+      wrapperArgs =
+        program:
+        lib.concatStringsSep " \\\n          " (
+          lib.optional (icaFlag program != null) ''--add-flags "${icaFlag program} $ICAInstDir"''
+          ++ [
+            ''--set ICAROOT "$ICAInstDir"''
+            ''--prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"''
+            ''--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${gstPluginPath}"''
+            ''--prefix LD_LIBRARY_PATH : "${ldLibraryPath program}"''
+            ''--set LD_PRELOAD "${libredirect}/lib/libredirect.so ${lib.getLib pcsclite}/lib/libpcsclite.so"''
+            ''--set NIX_REDIRECTS "/usr/share/zoneinfo=${tzdata}/share/zoneinfo:/etc/zoneinfo=${tzdata}/share/zoneinfo:/etc/timezone=$ICAInstDir/timezone"''
+          ]
+        );
+
+      wrap = program: ''
+        wrapProgram $out/opt/citrix-icaclient/${program} \
+          ${wrapperArgs program}
+      '';
+
+      wrapLink = program: ''
+        ${wrap program}
+        ln -sf $out/opt/citrix-icaclient/${program} $out/bin/${baseNameOf program}
+      '';
+
+      makeBinWrapper = program: wrapperName: ''
+        makeWrapper $out/opt/citrix-icaclient/${program} $out/bin/${wrapperName} \
+          ${wrapperArgs program}
+      '';
+
+      copyCert = path: ''
+        cp -v ${path} $out/opt/citrix-icaclient/keystore/cacerts/${baseNameOf path}
+      '';
+
+      mkWrappers = lib.concatMapStringsSep "\n";
+
+      toWrap = [
+        "adapter"
+        "selfservice"
+        "util/configmgr"
+        "util/conncenter"
+        "util/ctx_rehash"
+        "util/ctxwebhelper"
+      ];
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,share/applications}
+      export ICAInstDir="$out/opt/citrix-icaclient"
+      export HOME=$(mktemp -d)
+
+      # Run upstream installer in the store-path.
+      sed -i \
+        -e 's,^ANSWER="",ANSWER="$INSTALLER_YES",g' \
+        -e 's,/bin/true,true,g' \
+        -e 's, -C / , -C . ,g' \
+        -e 's,^[[:space:]]*install_deviceTrust "\$ICAInstDir",      :,' \
+        -e 's,^[[:space:]]*install_EPA_with_prompt "\$ICAInstDir",      :,' \
+        -e 's,^[[:space:]]*install_fido2Service "\$CDSourceDir" "\$ICAInstDir",  :,' \
+        ./linuxx64/hinst
+      source_date=$(date --utc --date=@$SOURCE_DATE_EPOCH "+%F %T")
+      faketime -f "$source_date" ${stdenv.shell} linuxx64/hinst CDROM "$(pwd)"
+
+      # The GCC 11 package line links against libsoup 3 and WebKitGTK 4.1, but
+      # the tarball still contains the legacy WebKitGTK 4.0 bundle.
+      rm -rf "$ICAInstDir/Webkit2gtk4.0"
+
+      if [ -f "$ICAInstDir/util/setlog" ]; then
+        chmod +x "$ICAInstDir/util/setlog"
+        ln -sf "$ICAInstDir/util/setlog" "$out/bin/citrix-setlog"
+      fi
+      ${mkWrappers wrapLink toWrap}
+      ${makeBinWrapper "wfica" "wfica"}
+      ${mkWrappers wrap [
+        "PrimaryAuthManager"
+        "ServiceRecord"
+        "AuthManagerDaemon"
+      ]}
+
+      ln -sf $ICAInstDir/util/storebrowse $out/bin/storebrowse
+
+      # As explained in https://wiki.archlinux.org/index.php/Citrix#Security_Certificates
+      echo "Expanding certificates..."
+      pushd "$ICAInstDir/keystore/cacerts"
+      awk 'BEGIN {c=0;} /BEGIN CERT/{c++} { print > "cert." c ".pem"}' \
+        < ${cacert}/etc/ssl/certs/ca-bundle.crt
+      popd
+
+      ${mkWrappers copyCert extraCerts}
+
+      # We support only Gstreamer 1.0
+      rm $ICAInstDir/util/{gst_aud_{play,read},gst_*0.10,libgstflatstm0.10.so} || true
+      ln -sf $ICAInstDir/util/gst_play1.0 $ICAInstDir/util/gst_play
+      ln -sf $ICAInstDir/util/gst_read1.0 $ICAInstDir/util/gst_read
+      # `hinst` disables multimedia when it cannot link into FHS plugin
+      # directories. In Nix we provide the plugin path via wrappers instead.
+      sed -i 's/^MultiMedia=Off$/MultiMedia=On/' "$ICAInstDir/config/module.ini"
+
+      echo "We arbitrarily set the timezone to UTC. No known consequences at this point."
+      echo UTC > "$ICAInstDir/timezone"
+
+      echo "Patch .desktop files."
+      for desktop in "$ICAInstDir"/desktop/*.desktop; do
+        sed -i \
+          -e "s#/opt/Citrix/ICAClient#$ICAInstDir#g" \
+          "$desktop"
+
+        case "$(basename "$desktop")" in
+          citrixapp.desktop)
+            sed -i \
+              -e "s#^TryExec=.*#TryExec=$out/bin/selfservice#" \
+              -e "s#^Exec=.*#Exec=$out/bin/selfservice %u#" \
+              "$desktop"
+            ;;
+          citrixweb.desktop | ctxaadsso.desktop | fido2_llt.desktop | receiver.desktop | receiver_fido2.desktop)
+            sed -i \
+              -e "s#^TryExec=.*#TryExec=$out/bin/ctxwebhelper#" \
+              -e "s#^Exec=.*#Exec=$out/bin/ctxwebhelper %u#" \
+              "$desktop"
+            ;;
+          selfservice.desktop)
+            sed -i \
+              -e "s#^TryExec=.*#TryExec=$out/bin/selfservice#" \
+              -e "s#^Exec=.*#Exec=$out/bin/selfservice#" \
+              "$desktop"
+            ;;
+          wfica.desktop)
+            sed -i \
+              -e "s#^TryExec=.*#TryExec=$out/bin/adapter#" \
+              -e "s#^Exec=.*#Exec=$out/bin/adapter %f#" \
+              "$desktop"
+            ;;
+        esac
+      done
+
+      echo "Copy .desktop files."
+      cp $out/opt/citrix-icaclient/desktop/* $out/share/applications/
+
+      runHook postInstall
+    '';
+
+  # Make sure that `autoPatchelfHook` is executed before
+  # running `ctx_rehash`.
+  dontAutoPatchelf = true;
+  postFixup = ''
+    addAutoPatchelfSearchPath "$out/opt/citrix-icaclient/lib"
+    autoPatchelf -- "$out"
+
+    $out/opt/citrix-icaclient/util/ctx_rehash
+  '';
+
+  meta = {
+    license = lib.licenses.unfree;
+    description = "Citrix Workspace";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      khaneliman
+      flacks
+    ];
+    homepage = "https://www.citrix.com/downloads/workspace-app/betas-and-tech-previews/workspace-app-tp-gcc11-for-linux.html";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 54a8cad25c67..c97a41b78497 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -501,8 +501,9 @@ mapAliases {
   citrix_workspace_24_11_0 = throw "'citrix_workspace_24_11_0' has been removed because it depended on the removed webkitgtk_4_0."; # Added 2025-11-25
   citrix_workspace_25_03_0 = throw "'citrix_workspace_25_03_0' has been removed because it depended on the removed webkitgtk_4_0."; # Added 2025-11-25
   citrix_workspace_25_05_0 = throw "'citrix_workspace_25_05_0' has been removed because it depended on the removed webkitgtk_4_0."; # Added 2025-11-25
-  citrix_workspace_25_08_10 = throw "'citrix_workspace_25_08_10' has been removed because it depended on libsoup 2.4. Use 'citrix_workspace_26_04_0' instead."; # Added 2026-06-08
-  citrix_workspace_26_01_0 = throw "'citrix_workspace_26_01_0' has been removed because it depended on libsoup 2.4. Use 'citrix_workspace_26_04_0' instead."; # Added 2026-06-08
+  citrix_workspace_25_08_10 = throw "'citrix_workspace_25_08_10' has been removed because it depended on libsoup 2.4. Use 'citrix_workspace' instead."; # Added 2026-06-08
+  citrix_workspace_26_01_0 = throw "'citrix_workspace_26_01_0' has been removed because it depended on libsoup 2.4. Use 'citrix_workspace' instead."; # Added 2026-06-08
+  citrix_workspace_26_04_0 = citrix_workspace; # Added 2026-06-17
   citron-emu = throw "citron-emu was discontinued in february 2026"; # added 2026-02-19
   clamsmtp = throw "'clamsmtp' has been removed as it is unmaintained and broken"; # Added 2025-05-17
   clang12Stdenv = throw "clang12Stdenv has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c9fedd6b9dd..19ceb384e91d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1757,11 +1757,6 @@ with pkgs;
   ceph-client = ceph.client;
   ceph-dev = ceph;
 
-  inherit (callPackage ../applications/networking/remote/citrix-workspace { })
-    citrix_workspace_26_04_0
-    ;
-  citrix_workspace = citrix_workspace_26_04_0;
-
   colord-gtk4 = colord-gtk.override { withGtk4 = true; };
 
   connmanFull = connman.override {
