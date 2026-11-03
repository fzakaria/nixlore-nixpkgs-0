From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc{,Modules}: migrate to by-name
Date: Tue, 03 Nov 2026 23:15:56 +0000
Message-ID: <582877.patch.1f10f8e9f1f8@nixpkgs.nixlore.dev>
In-Reply-To: <582877@nixpkgs.nixlore.dev>
References: <582877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582877/commits/1f10f8e9f1f86889e04e2766f02799186558374d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/default.nix |  83 -------
 pkgs/applications/networking/znc/modules.nix | 244 -------------------
 pkgs/by-name/zn/znc/modules.nix              | 244 +++++++++++++++++++
 pkgs/by-name/zn/znc/package.nix              |  83 +++++++
 pkgs/top-level/all-packages.nix              |   4 +-
 5 files changed, 328 insertions(+), 330 deletions(-)
 delete mode 100644 pkgs/applications/networking/znc/default.nix
 delete mode 100644 pkgs/applications/networking/znc/modules.nix
 create mode 100644 pkgs/by-name/zn/znc/modules.nix
 create mode 100644 pkgs/by-name/zn/znc/package.nix

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
deleted file mode 100644
index 94c7c837a7b9..000000000000
--- a/pkgs/applications/networking/znc/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  openssl,
-  pkg-config,
-  withPerl ? false,
-  perl,
-  withPython ? false,
-  python3,
-  withTcl ? false,
-  tcl,
-  withCyrus ? true,
-  cyrus_sasl,
-  withUnicode ? true,
-  icu,
-  withZlib ? true,
-  zlib,
-  withIPv6 ? true,
-  withDebug ? false,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "znc";
-  version = "1.10.3";
-
-  src = fetchurl {
-    url = "https://znc.in/releases/archive/znc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-aPP2ZBtIDAQQEMVZbhI0BD4FyRN+2gYjOEUBdgMJX1s=";
-  };
-
-  postPatch = ''
-    substituteInPlace znc.pc.cmake.in \
-      --replace-fail 'bindir=''${exec_prefix}/@CMAKE_INSTALL_BINDIR@' "bindir=@CMAKE_INSTALL_FULL_BINDIR@" \
-      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' "libdir=@CMAKE_INSTALL_FULL_LIBDIR@" \
-      --replace-fail 'datadir=''${prefix}/@CMAKE_INSTALL_DATADIR@' "datadir=@CMAKE_INSTALL_FULL_DATADIR@" \
-      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' "includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@" \
-      --replace-fail 'datarootdir=''${prefix}/@CMAKE_INSTALL_DATAROOTDIR@' "datarootdir=@CMAKE_INSTALL_FULL_DATAROOTDIR@"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ]
-  ++ lib.optional withPerl perl
-  ++ lib.optional withPython python3
-  ++ lib.optional withTcl tcl
-  ++ lib.optional withCyrus cyrus_sasl
-  ++ lib.optional withUnicode icu
-  ++ lib.optional withZlib zlib;
-
-  configureFlags = [
-    (lib.enableFeature withPerl "perl")
-    (lib.enableFeature withPython "python")
-    (lib.enableFeature withTcl "tcl")
-    (lib.withFeatureAs withTcl "tcl" "${tcl}/lib")
-    (lib.enableFeature withCyrus "cyrus")
-  ]
-  ++ lib.optionals (!withIPv6) [ "--disable-ipv6" ]
-  ++ lib.optionals withDebug [ "--enable-debug" ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Advanced IRC bouncer";
-    homepage = "https://wiki.znc.in/ZNC";
-    maintainers = [
-    ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    pkgConfigModules = [ "znc" ];
-  };
-})
diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
deleted file mode 100644
index f89382bcc288..000000000000
--- a/pkgs/applications/networking/znc/modules.nix
+++ /dev/null
@@ -1,244 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  znc,
-  cmake,
-  pkg-config,
-  python3,
-  which,
-}:
-
-let
-  zncDerivation =
-    a@{
-      pname,
-      src,
-      module_name,
-      buildPhase ? ''
-        runHook preBuild
-
-        ${znc}/bin/znc-buildmod ${module_name}.cpp
-
-        runHook postBuild
-      '',
-      installPhase ? ''
-        runHook preInstall
-
-        install -D ${module_name}.so $out/lib/znc/${module_name}.so
-
-        runHook postInstall
-      '',
-      ...
-    }:
-    stdenv.mkDerivation (
-      a
-      // {
-        inherit buildPhase installPhase;
-
-        nativeBuildInputs = [
-          python3
-          which
-          cmake
-          pkg-config
-        ];
-
-        dontUseCmakeConfigure = true;
-
-        buildInputs = znc.buildInputs;
-
-        passthru.module_name = module_name;
-
-        meta = a.meta // {
-          platforms = lib.platforms.unix;
-        };
-      }
-    );
-
-in
-{
-
-  backlog = zncDerivation {
-    pname = "znc-backlog";
-    version = "0-unstable-2018-08-24";
-    module_name = "backlog";
-
-    src = fetchFromGitHub {
-      owner = "FruitieX";
-      repo = "znc-backlog";
-      rev = "44314a6aca0409ae59b0d841807261be1159fff4";
-      hash = "sha256-yhoMuwXul6zq4VPGn810PlFwiCUIvvV6wkQupE3svOQ=";
-    };
-
-    meta = {
-      description = "Request backlog for IRC channels";
-      homepage = "https://github.com/fruitiex/znc-backlog/";
-      license = lib.licenses.asl20;
-      maintainers = [ ];
-    };
-  };
-
-  clientbuffer = zncDerivation {
-    pname = "znc-clientbuffer";
-    version = "0-unstable-2021-05-30";
-    module_name = "clientbuffer";
-
-    src = fetchFromGitHub {
-      owner = "CyberShadow";
-      repo = "znc-clientbuffer";
-      rev = "9a7465b413b53408f5d7af86e84b1d08efb6bec0";
-      hash = "sha256-pAj4Iot0RFuNJOLSZFaXoH5BPb4vf0H8KPfIoo0kbig=";
-    };
-
-    meta = {
-      description = "ZNC module for client specific buffers";
-      homepage = "https://github.com/CyberShadow/znc-clientbuffer";
-      license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [
-        szlend
-        cybershadow
-      ];
-    };
-  };
-
-  clientaway = zncDerivation {
-    pname = "znc-clientaway";
-    version = "0-unstable-2017-04-28";
-    module_name = "clientaway";
-
-    src = fetchFromGitHub {
-      owner = "kylef-archive";
-      repo = "znc-contrib";
-      rev = "f6724a4a3b16b050088adde0cbeed74f189e5044";
-      hash = "sha256-KBd78ucRFbgV/jILS1OSsZqqKyjT4RmBfiBTKX8bbUY=";
-    };
-
-    meta = {
-      description = "ZNC clientaway module";
-      homepage = "https://github.com/kylef-archive/znc-contrib";
-      license = lib.licenses.gpl2;
-      maintainers = [ ];
-    };
-  };
-
-  fish = zncDerivation {
-    pname = "znc-fish";
-    version = "0-unstable-2017-06-26";
-    module_name = "fish";
-
-    src = fetchFromGitHub {
-      # this fork works with ZNC 1.7
-      owner = "oilslump";
-      repo = "znc-fish";
-      rev = "7d91467dbb195f7b591567911210523c6087662e";
-      hash = "sha256-VW/je7vDc9arbrj848T0bbeqP9qx7Az5SMOVecLrxc8=";
-    };
-
-    meta = {
-      description = "ZNC FiSH module";
-      homepage = "https://github.com/oilslump/znc-fish";
-      maintainers = [ ];
-      # has no license
-      license = lib.licenses.unfree;
-    };
-  };
-
-  ignore = zncDerivation {
-    pname = "znc-ignore";
-    version = "0-unstable-2017-04-28";
-    module_name = "ignore";
-
-    src = fetchFromGitHub {
-      owner = "kylef";
-      repo = "znc-contrib";
-      rev = "f6724a4a3b16b050088adde0cbeed74f189e5044";
-      hash = "sha256-KBd78ucRFbgV/jILS1OSsZqqKyjT4RmBfiBTKX8bbUY=";
-    };
-
-    meta = {
-      description = "ZNC ignore module";
-      homepage = "https://github.com/kylef/znc-contrib";
-      license = lib.licenses.gpl2;
-      maintainers = [ ];
-    };
-  };
-
-  palaver = zncDerivation rec {
-    pname = "znc-palaver";
-    version = "1.2.2";
-    module_name = "palaver";
-
-    src = fetchFromGitHub {
-      owner = "cocodelabs";
-      repo = "znc-palaver";
-      tag = version;
-      hash = "sha256-8W3uF1PrLQiEZm7JaFrpqmJLSFioa4F4qlM1J6Zua8U=";
-    };
-
-    meta = {
-      description = "Palaver ZNC module";
-      homepage = "https://github.com/cocodelabs/znc-palaver";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ szlend ];
-    };
-  };
-
-  playback = zncDerivation {
-    pname = "znc-playback";
-    version = "0-unstable-2020-05-10";
-    module_name = "playback";
-
-    src = fetchFromGitHub {
-      owner = "jpnurmi";
-      repo = "znc-playback";
-      rev = "8dd128bfe2b24b2cc6a9ea2e2d28bfaa28d2a833";
-      hash = "sha256-/hmwhrWDYGzjfmTeCB4mk+FABAJNZvREnuxzvzl6uo4=";
-    };
-
-    meta = {
-      description = "Advanced playback module for ZNC";
-      homepage = "https://github.com/jpnurmi/znc-playback";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  privmsg = zncDerivation {
-    pname = "znc-privmsg";
-    version = "0-unstable-2017-04-28";
-    module_name = "privmsg";
-
-    src = fetchFromGitHub {
-      owner = "kylef";
-      repo = "znc-contrib";
-      rev = "f6724a4a3b16b050088adde0cbeed74f189e5044";
-      hash = "sha256-KBd78ucRFbgV/jILS1OSsZqqKyjT4RmBfiBTKX8bbUY=";
-    };
-
-    meta = {
-      description = "ZNC privmsg module";
-      homepage = "https://github.com/kylef/znc-contrib";
-      # has no license
-      license = lib.licenses.unfree;
-    };
-  };
-
-  push = zncDerivation rec {
-    pname = "znc-push";
-    version = "1.1.0";
-    module_name = "push";
-
-    src = fetchFromGitHub {
-      owner = "jreese";
-      repo = "znc-push";
-      tag = "v${version}";
-      hash = "sha256-OS2nIU/DlESpJT82cWhb75TizSO7LQr74CMz09ulKyQ=";
-    };
-
-    meta = {
-      description = "Push notification service module for ZNC";
-      homepage = "https://github.com/jreese/znc-push";
-      license = lib.licenses.mit;
-      maintainers = [ ];
-    };
-  };
-}
diff --git a/pkgs/by-name/zn/znc/modules.nix b/pkgs/by-name/zn/znc/modules.nix
new file mode 100644
index 000000000000..f89382bcc288
--- /dev/null
+++ b/pkgs/by-name/zn/znc/modules.nix
@@ -0,0 +1,244 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  znc,
+  cmake,
+  pkg-config,
+  python3,
+  which,
+}:
+
+let
+  zncDerivation =
+    a@{
+      pname,
+      src,
+      module_name,
+      buildPhase ? ''
+        runHook preBuild
+
+        ${znc}/bin/znc-buildmod ${module_name}.cpp
+
+        runHook postBuild
+      '',
+      installPhase ? ''
+        runHook preInstall
+
+        install -D ${module_name}.so $out/lib/znc/${module_name}.so
+
+        runHook postInstall
+      '',
+      ...
+    }:
+    stdenv.mkDerivation (
+      a
+      // {
+        inherit buildPhase installPhase;
+
+        nativeBuildInputs = [
+          python3
+          which
+          cmake
+          pkg-config
+        ];
+
+        dontUseCmakeConfigure = true;
+
+        buildInputs = znc.buildInputs;
+
+        passthru.module_name = module_name;
+
+        meta = a.meta // {
+          platforms = lib.platforms.unix;
+        };
+      }
+    );
+
+in
+{
+
+  backlog = zncDerivation {
+    pname = "znc-backlog";
+    version = "0-unstable-2018-08-24";
+    module_name = "backlog";
+
+    src = fetchFromGitHub {
+      owner = "FruitieX";
+      repo = "znc-backlog";
+      rev = "44314a6aca0409ae59b0d841807261be1159fff4";
+      hash = "sha256-yhoMuwXul6zq4VPGn810PlFwiCUIvvV6wkQupE3svOQ=";
+    };
+
+    meta = {
+      description = "Request backlog for IRC channels";
+      homepage = "https://github.com/fruitiex/znc-backlog/";
+      license = lib.licenses.asl20;
+      maintainers = [ ];
+    };
+  };
+
+  clientbuffer = zncDerivation {
+    pname = "znc-clientbuffer";
+    version = "0-unstable-2021-05-30";
+    module_name = "clientbuffer";
+
+    src = fetchFromGitHub {
+      owner = "CyberShadow";
+      repo = "znc-clientbuffer";
+      rev = "9a7465b413b53408f5d7af86e84b1d08efb6bec0";
+      hash = "sha256-pAj4Iot0RFuNJOLSZFaXoH5BPb4vf0H8KPfIoo0kbig=";
+    };
+
+    meta = {
+      description = "ZNC module for client specific buffers";
+      homepage = "https://github.com/CyberShadow/znc-clientbuffer";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [
+        szlend
+        cybershadow
+      ];
+    };
+  };
+
+  clientaway = zncDerivation {
+    pname = "znc-clientaway";
+    version = "0-unstable-2017-04-28";
+    module_name = "clientaway";
+
+    src = fetchFromGitHub {
+      owner = "kylef-archive";
+      repo = "znc-contrib";
+      rev = "f6724a4a3b16b050088adde0cbeed74f189e5044";
+      hash = "sha256-KBd78ucRFbgV/jILS1OSsZqqKyjT4RmBfiBTKX8bbUY=";
+    };
+
+    meta = {
+      description = "ZNC clientaway module";
+      homepage = "https://github.com/kylef-archive/znc-contrib";
+      license = lib.licenses.gpl2;
+      maintainers = [ ];
+    };
+  };
+
+  fish = zncDerivation {
+    pname = "znc-fish";
+    version = "0-unstable-2017-06-26";
+    module_name = "fish";
+
+    src = fetchFromGitHub {
+      # this fork works with ZNC 1.7
+      owner = "oilslump";
+      repo = "znc-fish";
+      rev = "7d91467dbb195f7b591567911210523c6087662e";
+      hash = "sha256-VW/je7vDc9arbrj848T0bbeqP9qx7Az5SMOVecLrxc8=";
+    };
+
+    meta = {
+      description = "ZNC FiSH module";
+      homepage = "https://github.com/oilslump/znc-fish";
+      maintainers = [ ];
+      # has no license
+      license = lib.licenses.unfree;
+    };
+  };
+
+  ignore = zncDerivation {
+    pname = "znc-ignore";
+    version = "0-unstable-2017-04-28";
+    module_name = "ignore";
+
+    src = fetchFromGitHub {
+      owner = "kylef";
+      repo = "znc-contrib";
+      rev = "f6724a4a3b16b050088adde0cbeed74f189e5044";
+      hash = "sha256-KBd78ucRFbgV/jILS1OSsZqqKyjT4RmBfiBTKX8bbUY=";
+    };
+
+    meta = {
+      description = "ZNC ignore module";
+      homepage = "https://github.com/kylef/znc-contrib";
+      license = lib.licenses.gpl2;
+      maintainers = [ ];
+    };
+  };
+
+  palaver = zncDerivation rec {
+    pname = "znc-palaver";
+    version = "1.2.2";
+    module_name = "palaver";
+
+    src = fetchFromGitHub {
+      owner = "cocodelabs";
+      repo = "znc-palaver";
+      tag = version;
+      hash = "sha256-8W3uF1PrLQiEZm7JaFrpqmJLSFioa4F4qlM1J6Zua8U=";
+    };
+
+    meta = {
+      description = "Palaver ZNC module";
+      homepage = "https://github.com/cocodelabs/znc-palaver";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ szlend ];
+    };
+  };
+
+  playback = zncDerivation {
+    pname = "znc-playback";
+    version = "0-unstable-2020-05-10";
+    module_name = "playback";
+
+    src = fetchFromGitHub {
+      owner = "jpnurmi";
+      repo = "znc-playback";
+      rev = "8dd128bfe2b24b2cc6a9ea2e2d28bfaa28d2a833";
+      hash = "sha256-/hmwhrWDYGzjfmTeCB4mk+FABAJNZvREnuxzvzl6uo4=";
+    };
+
+    meta = {
+      description = "Advanced playback module for ZNC";
+      homepage = "https://github.com/jpnurmi/znc-playback";
+      license = lib.licenses.asl20;
+    };
+  };
+
+  privmsg = zncDerivation {
+    pname = "znc-privmsg";
+    version = "0-unstable-2017-04-28";
+    module_name = "privmsg";
+
+    src = fetchFromGitHub {
+      owner = "kylef";
+      repo = "znc-contrib";
+      rev = "f6724a4a3b16b050088adde0cbeed74f189e5044";
+      hash = "sha256-KBd78ucRFbgV/jILS1OSsZqqKyjT4RmBfiBTKX8bbUY=";
+    };
+
+    meta = {
+      description = "ZNC privmsg module";
+      homepage = "https://github.com/kylef/znc-contrib";
+      # has no license
+      license = lib.licenses.unfree;
+    };
+  };
+
+  push = zncDerivation rec {
+    pname = "znc-push";
+    version = "1.1.0";
+    module_name = "push";
+
+    src = fetchFromGitHub {
+      owner = "jreese";
+      repo = "znc-push";
+      tag = "v${version}";
+      hash = "sha256-OS2nIU/DlESpJT82cWhb75TizSO7LQr74CMz09ulKyQ=";
+    };
+
+    meta = {
+      description = "Push notification service module for ZNC";
+      homepage = "https://github.com/jreese/znc-push";
+      license = lib.licenses.mit;
+      maintainers = [ ];
+    };
+  };
+}
diff --git a/pkgs/by-name/zn/znc/package.nix b/pkgs/by-name/zn/znc/package.nix
new file mode 100644
index 000000000000..94c7c837a7b9
--- /dev/null
+++ b/pkgs/by-name/zn/znc/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  openssl,
+  pkg-config,
+  withPerl ? false,
+  perl,
+  withPython ? false,
+  python3,
+  withTcl ? false,
+  tcl,
+  withCyrus ? true,
+  cyrus_sasl,
+  withUnicode ? true,
+  icu,
+  withZlib ? true,
+  zlib,
+  withIPv6 ? true,
+  withDebug ? false,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "znc";
+  version = "1.10.3";
+
+  src = fetchurl {
+    url = "https://znc.in/releases/archive/znc-${finalAttrs.version}.tar.gz";
+    hash = "sha256-aPP2ZBtIDAQQEMVZbhI0BD4FyRN+2gYjOEUBdgMJX1s=";
+  };
+
+  postPatch = ''
+    substituteInPlace znc.pc.cmake.in \
+      --replace-fail 'bindir=''${exec_prefix}/@CMAKE_INSTALL_BINDIR@' "bindir=@CMAKE_INSTALL_FULL_BINDIR@" \
+      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' "libdir=@CMAKE_INSTALL_FULL_LIBDIR@" \
+      --replace-fail 'datadir=''${prefix}/@CMAKE_INSTALL_DATADIR@' "datadir=@CMAKE_INSTALL_FULL_DATADIR@" \
+      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' "includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@" \
+      --replace-fail 'datarootdir=''${prefix}/@CMAKE_INSTALL_DATAROOTDIR@' "datarootdir=@CMAKE_INSTALL_FULL_DATAROOTDIR@"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optional withPerl perl
+  ++ lib.optional withPython python3
+  ++ lib.optional withTcl tcl
+  ++ lib.optional withCyrus cyrus_sasl
+  ++ lib.optional withUnicode icu
+  ++ lib.optional withZlib zlib;
+
+  configureFlags = [
+    (lib.enableFeature withPerl "perl")
+    (lib.enableFeature withPython "python")
+    (lib.enableFeature withTcl "tcl")
+    (lib.withFeatureAs withTcl "tcl" "${tcl}/lib")
+    (lib.enableFeature withCyrus "cyrus")
+  ]
+  ++ lib.optionals (!withIPv6) [ "--disable-ipv6" ]
+  ++ lib.optionals withDebug [ "--enable-debug" ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Advanced IRC bouncer";
+    homepage = "https://wiki.znc.in/ZNC";
+    maintainers = [
+    ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "znc" ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd95ac19d8d8..d9bcf8a2d347 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10248,9 +10248,7 @@ with pkgs;
     inherit (stdenv) mkDerivation;
   };
 
-  znc = callPackage ../applications/networking/znc { };
-
-  zncModules = recurseIntoAttrs (callPackage ../applications/networking/znc/modules.nix { });
+  zncModules = recurseIntoAttrs (callPackage ../by-name/zn/znc/modules.nix { });
 
   inherit
     ({
