From: "Rychagov Danila" <rychagovda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 1c-enterprise-server: init at 8.3.27.1606
Date: Wed, 01 Oct 2025 13:42:29 +0000
Message-ID: <447739.patch.9bf9d9a66f63@nixpkgs.nixlore.dev>
In-Reply-To: <447739@nixpkgs.nixlore.dev>
References: <447739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447739/commits/9bf9d9a66f637ef49ebf3c749bcb248a4bc20c73
X-GitHub-Login: cmdorexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../_1/_1c-enterprise-client/package.nix      | 86 +++++++----------
 .../_1/_1c-enterprise-common/default.nix      | 63 +++++++++++++
 .../_1/_1c-enterprise-server/default.nix      | 93 +++++++++++++++++++
 pkgs/by-name/_1/_1c-enterprise/default.nix    | 29 ++++++
 4 files changed, 216 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/_1/_1c-enterprise-common/default.nix
 create mode 100644 pkgs/by-name/_1/_1c-enterprise-server/default.nix
 create mode 100644 pkgs/by-name/_1/_1c-enterprise/default.nix

diff --git a/pkgs/by-name/_1/_1c-enterprise-client/package.nix b/pkgs/by-name/_1/_1c-enterprise-client/package.nix
index 5e5950735082..1b383fe4d52e 100644
--- a/pkgs/by-name/_1/_1c-enterprise-client/package.nix
+++ b/pkgs/by-name/_1/_1c-enterprise-client/package.nix
@@ -1,10 +1,9 @@
-#TODO LIST:
-#1. Split to _1c-enterprise-common/_1c-enterprise-client/_1c-enterprise-server and symlink _1c-enterprise-server and _1c-enterprise-common to _1c-enterprise-client
-#2. Add systemd and 1cv8usr:1cv8grp for _1c-enterprise-server
 { stdenv
 , dpkg
 , autoPatchelfHook
 , makeWrapper
+, _1c-enterprise-common
+, _1c-enterprise-server
 , glib
 , glibc
 , gtk3
@@ -26,7 +25,7 @@
 , openssl
 , libxml2
 , zlib
-, requireFile # or use fetchurl
+, requireFile
 , openal
 , libssh
 , libGLU
@@ -38,42 +37,30 @@
 , patchelf
 , gsettings-desktop-schemas
 , copyDesktopItems
+, versions ? ""
+, callPackage
 , ...
 }:
 
 let
-  pkgName = "_1c-enterprise-client";
-  pkgVersion = "8.3.27.1606";
-  Version =  lib.versions.splitVersion pkgVersion;
-  pkgVersion3 =  builtins.concatStringsSep "." (lib.take 3 Version);
-  pkgVersionBuild = builtins.elemAt Version 3;
-  pkgVersionStr = "${pkgVersion3}-${pkgVersionBuild}";
-  # Define the deb files
-  clientDeb = requireFile {
-    name = "1c-enterprise-${pkgVersion}-client_${pkgVersionStr}_amd64.deb";
-    url = "https://releases.1c.ru/project/Platform83";
-    sha256 = "sha256-gTylZZNYM7mSxqwKGDQktF8swBl1cSkHIC0K833cnhQ=";
-  };
-  commonDeb = requireFile {
-    name = "1c-enterprise-${pkgVersion}-common_${pkgVersionStr}_amd64.deb";
-    url = "https://releases.1c.ru/project/Platform83";
-    sha256 = "sha256-PGjttk+GIum/4yp9rwG5iRXhIkUkP35bNP2hVUpDB5s=";
-  };
-  serverDeb = requireFile {
-    name = "1c-enterprise-${pkgVersion}-server_${pkgVersionStr}_amd64.deb";
-    url = "https://releases.1c.ru/project/Platform83";
-    sha256 = "sha256-l4vibq5/V78CgDwoIFJnS4PC2chXfPEyvOrcVnq+KNg=";
-  };
+  v = callPackage ../_1c-enterprise {};
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = pkgName;
-  version = pkgVersion;
-  pkgversion = pkgVersionStr;
-  src = ./.;
+  pname = "_1c-enterprise-client";
+  version = v.pkgVersion;
+  pkgversion = v.pkgVersionStr;
+  src = requireFile v.clientDebInfo;
 
-  nativeBuildInputs = [ dpkg patchelf autoPatchelfHook makeWrapper ];
+  nativeBuildInputs = [
+    dpkg
+    patchelf
+    autoPatchelfHook
+    makeWrapper
+    copyDesktopItems
+  ];
 
   buildInputs = [
+    _1c-enterprise-common
     stdenv.cc.cc.lib
     glibc
     e2fsprogs
@@ -114,44 +101,35 @@ stdenv.mkDerivation (finalAttrs: {
     libsoup_2_4
     libGL
     gsettings-desktop-schemas
-    copyDesktopItems
   ];
 
   unpackPhase = ''
-   dpkg-deb -x ${clientDeb} .
-   dpkg-deb -x ${commonDeb} .
-   dpkg-deb -x ${serverDeb} .
+    dpkg-deb -x $src .
   '';
 
-  preInstall = ''
-    mkdir -p $out/{bin,opt/1cv8/{conf,common},share/applications,sbin}
-    cat > $out/sbin/ldconfig <<EOF
-    #!${stdenv.shell}
-    echo "ldconfig dummy"
-    EOF
-    chmod +x $out/sbin/ldconfig
-    export PATH="/sbin:$PATH"
-  '';
 
   installPhase = ''
     runHook preInstall
 
+    mkdir -p $out/{bin,opt/1cv8/{conf,common},share/applications,sbin}
     cp -r ./opt $out
     cp -r ./usr/share $out
-    find $out/opt/1cv8 -name 'libstdc++.so.6' -delete
-    find $out/opt/1cv8 -name 'libcairo-v8.so' -delete
+
+    ln -sf ${_1c-enterprise-common}/opt/1cv8/x86_64/${finalAttrs.version}/* $out/opt/1cv8/x86_64/${finalAttrs.version}/
+    ln -sf ${_1c-enterprise-server}/opt/1cv8/x86_64/${finalAttrs.version}/* $out/opt/1cv8/x86_64/${finalAttrs.version}/
+
     mv $out/opt/1cv8/x86_64/${finalAttrs.version}/1cestart-${finalAttrs.pkgversion}.desktop $out/share/applications/1cestart-${finalAttrs.pkgversion}.desktop
 
     runHook postInstall
   '';
 
-
   postInstall = ''
     ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/1cestart $out/opt/1cv8/common/1cestart
     ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/1cestart $out/bin/1cestart
     ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/1cv8 $out/bin/1cv8
     ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/1cv8c $out/bin/1cv8c
     ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/1cv8s $out/bin/1cv8s
+
     substituteInPlace $out/share/applications/1cestart-${finalAttrs.pkgversion}.desktop \
       --replace "/opt/1cv8/common/1cestart" "1cestart"
     substituteInPlace $out/share/applications/1cv8-${finalAttrs.pkgversion}.desktop \
@@ -163,12 +141,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   preFixup = ''
-  '';
-
-  postFixup = ''
-    if [ -d $out/opt/1cv8 ]; then
-      addAutoPatchelfSearchPath $out/opt/1cv8/x86_64/${finalAttrs.version}/
-    fi
+    addAutoPatchelfSearchPath "$out/opt/1cv8/x86_64/${finalAttrs.version}"
+    addAutoPatchelfSearchPath "${_1c-enterprise-common}/opt/1cv8/x86_64/${finalAttrs.version}"
+    addAutoPatchelfSearchPath "${_1c-enterprise-server}/opt/1cv8/x86_64/${finalAttrs.version}"
+    autoPatchelf $out
   '';
 
   meta = with lib; {
@@ -176,9 +152,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://1c.ru";
     license = {
       fullName = "License agreement for 1C:Enterprise 8.3";
-      url = "file://${out}/opt/1cv8/x86_64/${finalAttrs.version}/licenses/1CEnterprise_en.htm ";
+      url = "file://${out}/opt/1cv8/x86_64/${finalAttrs.version}/licenses/1CEnterprise_en.htm";
       free = false;
     };
     platforms = [ "x86_64-linux" ];
   };
-})
\ No newline at end of file
+})
diff --git a/pkgs/by-name/_1/_1c-enterprise-common/default.nix b/pkgs/by-name/_1/_1c-enterprise-common/default.nix
new file mode 100644
index 000000000000..953aac527f0d
--- /dev/null
+++ b/pkgs/by-name/_1/_1c-enterprise-common/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, dpkg
+, autoPatchelfHook
+, makeWrapper
+, glibc
+, glib
+, lib
+, requireFile
+, libxml2
+, versions ? ""
+, callPackage
+, ...
+}:
+
+let
+  v = callPackage ../_1c-enterprise {};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "_1c-enterprise-common";
+  version = v.pkgVersion;
+  pkgversion = v.pkgVersionStr;
+  src = requireFile v.commonDebInfo;
+
+  nativeBuildInputs = [ dpkg autoPatchelfHook makeWrapper ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    glibc
+    glib
+    libxml2
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt}
+    find ./opt/1cv8 -name 'libstdc++.so.6' -delete
+    find ./opt/1cv8 -name 'libstdc++.so.6.0.28' -delete
+    cp -r ./opt $out
+    cp -r ./usr/share $out
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/addnhost64 $out/bin/addnhost64
+  '';
+
+  meta = with lib; {
+    description = "1C:Enterprise ${finalAttrs.version} common components";
+    homepage = "https://1c.ru";
+    license = {
+      fullName = "License agreement for 1C:Enterprise 8.3";
+      url = "file://${out}/opt/1cv8/x86_64/${finalAttrs.version}/licenses/1CEnterprise_en.htm";
+      free = false;
+    };
+    platforms = [ "x86_64-linux" ];
+  };
+})
\ No newline at end of file
diff --git a/pkgs/by-name/_1/_1c-enterprise-server/default.nix b/pkgs/by-name/_1/_1c-enterprise-server/default.nix
new file mode 100644
index 000000000000..96b4aedf1a9e
--- /dev/null
+++ b/pkgs/by-name/_1/_1c-enterprise-server/default.nix
@@ -0,0 +1,93 @@
+#TODO LIST:
+#1. Add systemd and 1cv8usr:1cv8grp for _1c-enterprise-server
+{ stdenv
+, dpkg
+, autoPatchelfHook
+, makeWrapper
+, _1c-enterprise-common
+, requireFile
+, glib
+, glibc
+, lib
+, e2fsprogs
+, krb5
+, libssh
+, unixODBC
+, patchelf
+, versions ? ""
+, callPackage
+, ...
+}:
+
+let
+  v = callPackage ../_1c-enterprise {};
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "_1c-enterprise-server";
+  version = v.pkgVersion;
+  pkgversion = v.pkgVersionStr;
+  src = requireFile v.serverDebInfo;
+
+  nativeBuildInputs = [ dpkg patchelf autoPatchelfHook makeWrapper ];
+
+  buildInputs = [
+    _1c-enterprise-common
+    stdenv.cc.cc.lib
+    glibc
+    e2fsprogs
+    krb5
+    glib
+    libssh
+    unixODBC
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+#    ln -sf ${_1c-enterprise-common}/opt/1cv8/x86_64/${finalAttrs.version}/*.so       $out/opt/1cv8/x86_64/${finalAttrs.version}/
+#    ln -sf ${_1c-enterprise-common}/opt/1cv8/x86_64/${finalAttrs.version}/lib*       $out/opt/1cv8/x86_64/${finalAttrs.version}/
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,opt,share/applications}
+    find ./opt/1cv8 -name 'libcairo-v8.so' -delete
+    cp -r ./opt $out
+    cp -r ./usr/share $out
+
+    ln -s ${_1c-enterprise-common}/opt/1cv8/x86_64/${finalAttrs.version}/* $out/opt/1cv8/x86_64/${finalAttrs.version}/
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/ci     $out/bin/ci
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/dbda   $out/bin/dbda
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/dbgs   $out/bin/dbgs
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/ibcmd  $out/bin/ibcmd
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/ibsrv  $out/bin/ibsrv
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/rac    $out/bin/rac
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/ragent $out/bin/ragent
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/ras    $out/bin/ras
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/rmngr  $out/bin/rmngr
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/rmstt  $out/bin/rmstt
+    ln -s $out/opt/1cv8/x86_64/${finalAttrs.version}/rphost $out/bin/rphost
+  '';
+
+  preFixup = ''
+    addAutoPatchelfSearchPath "$out/opt/1cv8/x86_64/${finalAttrs.version}"
+    autoPatchelf $out
+  '';
+
+  meta = with lib; {
+    description = "1C:Enterprise ${finalAttrs.version} server";
+    homepage = "https://1c.ru";
+    license = {
+      fullName = "License agreement for 1C:Enterprise 8.3";
+      url = "file://${out}/opt/1cv8/x86_64/${finalAttrs.version}/licenses/1CEnterprise_en.htm";
+      free = false;
+    };
+    platforms = [ "x86_64-linux" ];
+  };
+})
\ No newline at end of file
diff --git a/pkgs/by-name/_1/_1c-enterprise/default.nix b/pkgs/by-name/_1/_1c-enterprise/default.nix
new file mode 100644
index 000000000000..5b6d0fc76d51
--- /dev/null
+++ b/pkgs/by-name/_1/_1c-enterprise/default.nix
@@ -0,0 +1,29 @@
+{ lib }:
+
+let
+  pkgVersion = "8.3.27.1606";
+  versionParts = lib.versions.splitVersion pkgVersion;
+  versionShort = builtins.concatStringsSep "." (lib.take 3 versionParts);
+  versionBuild = builtins.elemAt versionParts 3;
+  pkgVersionStr = "${versionShort}-${versionBuild}";
+in {
+  inherit pkgVersion versionShort versionBuild pkgVersionStr;
+
+  commonDebInfo = {
+    name = "1c-enterprise-${pkgVersion}-common_${pkgVersionStr}_amd64.deb";
+    url = "https://releases.1c.ru/project/Platform83";
+    sha256 = "sha256-PGjttk+GIum/4yp9rwG5iRXhIkUkP35bNP2hVUpDB5s=";
+  };
+
+  clientDebInfo = {
+    name = "1c-enterprise-${pkgVersion}-client_${pkgVersionStr}_amd64.deb";
+    url = "https://releases.1c.ru/project/Platform83";
+    sha256 = "sha256-gTylZZNYM7mSxqwKGDQktF8swBl1cSkHIC0K833cnhQ=";
+  };
+
+  serverDebInfo = {
+    name = "1c-enterprise-${pkgVersion}-server_${pkgVersionStr}_amd64.deb";
+    url = "https://releases.1c.ru/project/Platform83";
+    sha256 = "sha256-l4vibq5/V78CgDwoIFJnS4PC2chXfPEyvOrcVnq+KNg=";
+  };
+}
\ No newline at end of file
