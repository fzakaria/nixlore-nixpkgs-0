From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openconnect{,_openssl}: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:04 +0000
Message-ID: <529731.patch.1aa08524d628@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/1aa08524d6282b64ffcef7e1aaa9b15aac748cb7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openconnect/package.nix       | 77 +++++++++++++++++++
 .../op/openconnect_openssl/package.nix        |  7 ++
 pkgs/tools/networking/openconnect/common.nix  | 74 ------------------
 pkgs/tools/networking/openconnect/default.nix | 22 ------
 pkgs/top-level/all-packages.nix               |  6 +-
 5 files changed, 87 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/op/openconnect/package.nix
 create mode 100644 pkgs/by-name/op/openconnect_openssl/package.nix
 delete mode 100644 pkgs/tools/networking/openconnect/common.nix
 delete mode 100644 pkgs/tools/networking/openconnect/default.nix

diff --git a/pkgs/by-name/op/openconnect/package.nix b/pkgs/by-name/op/openconnect/package.nix
new file mode 100644
index 000000000000..ff4056cfc531
--- /dev/null
+++ b/pkgs/by-name/op/openconnect/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  gnutls,
+  p11-kit,
+  openssl,
+  useOpenSSL ? false,
+  gmp,
+  libxml2,
+  stoken,
+  zlib,
+  pcsclite,
+  vpnc-scripts,
+  useDefaultExternalBrowser ?
+    stdenv.hostPlatform.isLinux && stdenv.buildPlatform == stdenv.hostPlatform, # xdg-utils doesn't cross-compile
+  xdg-utils,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "openconnect";
+  version = "9.12-unstable-2025-11-03";
+
+  src = fetchFromGitLab {
+    owner = "openconnect";
+    repo = "openconnect";
+    rev = "0dcdff87db65daf692dc323732831391d595d98d";
+    hash = "sha256-AvowUEDkXvR+QkhJbZU759fZjIqj/mO8HjP2Ka3lH1U=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  configureFlags = [
+    "--with-vpnc-script=${vpnc-scripts}/bin/vpnc-script"
+    "--disable-nls"
+    "--without-openssl-version-check"
+  ];
+
+  # Not finding iconv on Darwin
+  env = {
+    am_cv_func_iconv_works = "yes";
+  };
+
+  buildInputs = [
+    gmp
+    libxml2
+    stoken
+    zlib
+    (if useOpenSSL then openssl else gnutls)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    p11-kit
+    pcsclite
+  ]
+  ++ lib.optional useDefaultExternalBrowser xdg-utils;
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  meta = {
+    description = "VPN Client for Cisco's AnyConnect SSL VPN";
+    homepage = "https://www.infradead.org/openconnect/";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [
+      tricktron
+      pentane
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "openconnect";
+  };
+}
diff --git a/pkgs/by-name/op/openconnect_openssl/package.nix b/pkgs/by-name/op/openconnect_openssl/package.nix
new file mode 100644
index 000000000000..42b85ff0fb1c
--- /dev/null
+++ b/pkgs/by-name/op/openconnect_openssl/package.nix
@@ -0,0 +1,7 @@
+{
+  openconnect,
+}:
+
+openconnect.override {
+  useOpenSSL = true;
+}
diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
deleted file mode 100644
index b9ff4d68382e..000000000000
--- a/pkgs/tools/networking/openconnect/common.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  version,
-  src,
-}:
-
-{
-  lib,
-  stdenv,
-  pkg-config,
-  gnutls,
-  p11-kit,
-  openssl,
-  useOpenSSL ? false,
-  gmp,
-  libxml2,
-  stoken,
-  zlib,
-  pcsclite,
-  vpnc-scripts,
-  useDefaultExternalBrowser ?
-    stdenv.hostPlatform.isLinux && stdenv.buildPlatform == stdenv.hostPlatform, # xdg-utils doesn't cross-compile
-  xdg-utils,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "openconnect";
-  inherit version src;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  configureFlags = [
-    "--with-vpnc-script=${vpnc-scripts}/bin/vpnc-script"
-    "--disable-nls"
-    "--without-openssl-version-check"
-  ];
-
-  # Not finding iconv on Darwin
-  env = {
-    am_cv_func_iconv_works = "yes";
-  };
-
-  buildInputs = [
-    gmp
-    libxml2
-    stoken
-    zlib
-    (if useOpenSSL then openssl else gnutls)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    p11-kit
-    pcsclite
-  ]
-  ++ lib.optional useDefaultExternalBrowser xdg-utils;
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  meta = {
-    description = "VPN Client for Cisco's AnyConnect SSL VPN";
-    homepage = "https://www.infradead.org/openconnect/";
-    license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [
-      tricktron
-      pentane
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "openconnect";
-  };
-}
diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
deleted file mode 100644
index 80409477f9bf..000000000000
--- a/pkgs/tools/networking/openconnect/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  callPackage,
-  fetchFromGitLab,
-}:
-let
-  common = opts: callPackage (import ./common.nix opts) { };
-in
-rec {
-  openconnect = common {
-    version = "9.12-unstable-2025-11-03";
-    src = fetchFromGitLab {
-      owner = "openconnect";
-      repo = "openconnect";
-      rev = "0dcdff87db65daf692dc323732831391d595d98d";
-      hash = "sha256-AvowUEDkXvR+QkhJbZU759fZjIqj/mO8HjP2Ka3lH1U=";
-    };
-  };
-
-  openconnect_openssl = openconnect.override {
-    useOpenSSL = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1698fcfed5a..56834e3bd07d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3114,9 +3114,9 @@ with pkgs;
   voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix { vulkanSupport = true; };
   voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix { onnxSupport = true; };
 
-  openconnectPackages = callPackage ../tools/networking/openconnect { };
-
-  inherit (openconnectPackages) openconnect openconnect_openssl;
+  openconnectPackages = {
+    inherit openconnect openconnect_openssl;
+  };
 
   buildWasmBindgenCli = callPackage ../build-support/wasm-bindgen-cli { };
 
