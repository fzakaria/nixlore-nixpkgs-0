From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/40] fahclient: move to by-name
Date: Thu, 21 Aug 2025 16:51:18 +0000
Message-ID: <435614.patch.3b5ed6c7888a@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/3b5ed6c7888ac952a4d6fe275fa9a5f1e8d4f79d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/foldingathome/client.nix     | 97 -------------------
 pkgs/by-name/fa/fahclient/package.nix         | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 97 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/foldingathome/client.nix
 create mode 100644 pkgs/by-name/fa/fahclient/package.nix

diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
deleted file mode 100644
index 4c2ffc4b6439..000000000000
--- a/pkgs/applications/science/misc/foldingathome/client.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  buildFHSEnv,
-  fetchFromGitHub,
-  ocl-icd,
-  openssl,
-  re2,
-  libevent,
-  git,
-  zlib,
-  expat,
-  scons,
-  stdenv,
-  extraPkgs ? [ ],
-}:
-let
-  pname = "fah-client";
-  version = "8.4.9";
-
-  cbangSrc = fetchFromGitHub {
-    owner = "cauldrondevelopmentllc";
-    repo = "cbang";
-    rev = "bastet-v${version}";
-    sha256 = "sha256-xApE5m8YyIFRJLQYeboWelWukuuIjHNZxPDyq0RzSL4=";
-  };
-
-  fah-client = stdenv.mkDerivation {
-    inherit pname version;
-
-    src = fetchFromGitHub {
-      owner = "FoldingAtHome";
-      repo = "fah-client-bastet";
-      rev = "v${version}";
-      sha256 = "sha256-PewXhmkTru2yJhMkenbn7pcmVsa7eomjrMvs1PUGph8=";
-    };
-
-    nativeBuildInputs = [
-      scons
-      re2
-      libevent
-      git
-    ];
-
-    buildInputs = [ openssl ];
-
-    postUnpack = ''
-      export CBANG_HOME=$NIX_BUILD_TOP/cbang
-
-      cp -r --no-preserve=mode ${cbangSrc} $CBANG_HOME
-    '';
-
-    preBuild = ''
-      scons -C $CBANG_HOME
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/{bin,share/applications}
-
-      cp fah-client $out/bin/fah-client
-
-      cp install/lin/fah-client.desktop.in $out/share/applications/fah-client.desktop
-      sed \
-        -e "s|Icon=.*|Icon=$out/share/feh-client/images/fahlogo.png|g" \
-        -e "s|%(PACKAGE_URL)s|https://github.com/FoldingAtHome/fah-client-bastet|g" \
-        -i $out/share/applications/fah-client.desktop
-
-      runHook postInstall
-    '';
-
-  };
-in
-buildFHSEnv {
-  inherit pname version;
-
-  targetPkgs =
-    _:
-    [
-      fah-client
-      ocl-icd
-      zlib
-      expat
-    ]
-    ++ extraPkgs;
-
-  runScript = "/bin/fah-client";
-
-  meta = {
-    description = "Folding@home client";
-    homepage = "https://foldingathome.org/";
-    license = lib.licenses.gpl3;
-    mainProgram = "fah-client";
-    maintainers = [ lib.maintainers.zimbatm ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/fa/fahclient/package.nix b/pkgs/by-name/fa/fahclient/package.nix
new file mode 100644
index 000000000000..4c2ffc4b6439
--- /dev/null
+++ b/pkgs/by-name/fa/fahclient/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildFHSEnv,
+  fetchFromGitHub,
+  ocl-icd,
+  openssl,
+  re2,
+  libevent,
+  git,
+  zlib,
+  expat,
+  scons,
+  stdenv,
+  extraPkgs ? [ ],
+}:
+let
+  pname = "fah-client";
+  version = "8.4.9";
+
+  cbangSrc = fetchFromGitHub {
+    owner = "cauldrondevelopmentllc";
+    repo = "cbang";
+    rev = "bastet-v${version}";
+    sha256 = "sha256-xApE5m8YyIFRJLQYeboWelWukuuIjHNZxPDyq0RzSL4=";
+  };
+
+  fah-client = stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchFromGitHub {
+      owner = "FoldingAtHome";
+      repo = "fah-client-bastet";
+      rev = "v${version}";
+      sha256 = "sha256-PewXhmkTru2yJhMkenbn7pcmVsa7eomjrMvs1PUGph8=";
+    };
+
+    nativeBuildInputs = [
+      scons
+      re2
+      libevent
+      git
+    ];
+
+    buildInputs = [ openssl ];
+
+    postUnpack = ''
+      export CBANG_HOME=$NIX_BUILD_TOP/cbang
+
+      cp -r --no-preserve=mode ${cbangSrc} $CBANG_HOME
+    '';
+
+    preBuild = ''
+      scons -C $CBANG_HOME
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/{bin,share/applications}
+
+      cp fah-client $out/bin/fah-client
+
+      cp install/lin/fah-client.desktop.in $out/share/applications/fah-client.desktop
+      sed \
+        -e "s|Icon=.*|Icon=$out/share/feh-client/images/fahlogo.png|g" \
+        -e "s|%(PACKAGE_URL)s|https://github.com/FoldingAtHome/fah-client-bastet|g" \
+        -i $out/share/applications/fah-client.desktop
+
+      runHook postInstall
+    '';
+
+  };
+in
+buildFHSEnv {
+  inherit pname version;
+
+  targetPkgs =
+    _:
+    [
+      fah-client
+      ocl-icd
+      zlib
+      expat
+    ]
+    ++ extraPkgs;
+
+  runScript = "/bin/fah-client";
+
+  meta = {
+    description = "Folding@home client";
+    homepage = "https://foldingathome.org/";
+    license = lib.licenses.gpl3;
+    mainProgram = "fah-client";
+    maintainers = [ lib.maintainers.zimbatm ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfc514d882da..ae9960872814 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15351,8 +15351,6 @@ with pkgs;
 
   flashprint = libsForQt5.callPackage ../applications/misc/flashprint { };
 
-  fahclient = callPackage ../applications/science/misc/foldingathome/client.nix { };
-
   gajim = callPackage ../applications/networking/instant-messengers/gajim {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-libav;
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
