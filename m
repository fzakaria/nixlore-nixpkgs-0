From: "Aleksandr Medvedev" <a.medvedev@just-ai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: 5.0.3.0 -> 5.1.0.6
Date: Wed, 11 Nov 2026 21:42:18 +0000
Message-ID: <586919.patch.1de7efdd4bc3@nixpkgs.nixlore.dev>
In-Reply-To: <586919@nixpkgs.nixlore.dev>
References: <586919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586919/commits/1de7efdd4bc3994ea0328f97638b143fba12cd60
X-GitHub-Login: alexmcgil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amnezia-vpn/libagw.nix  | 36 +++++++++++++++++++++++++
 pkgs/by-name/am/amnezia-vpn/package.nix | 13 +++++++--
 2 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/am/amnezia-vpn/libagw.nix

diff --git a/pkgs/by-name/am/amnezia-vpn/libagw.nix b/pkgs/by-name/am/amnezia-vpn/libagw.nix
new file mode 100644
index 000000000000..a586fb18251d
--- /dev/null
+++ b/pkgs/by-name/am/amnezia-vpn/libagw.nix
@@ -0,0 +1,36 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "libagw";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "amnezia-vpn";
+    repo = "libagw";
+    tag = "v${version}";
+    hash = "sha256-1Bst1PDwrfU6yIVe29P1lE2ZKjKdLZVVCxtG5cyFmpY=";
+  };
+
+  vendorHash = null;
+  env.CGO_ENABLED = 1;
+
+  buildPhase = ''
+    runHook preBuild
+
+    go build -buildmode=c-archive -trimpath -ldflags="-w -s" -o libagw.a ./archive
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 libagw.a $out/lib/libagw.a
+    install -Dm444 cabi/agw.h cabi/agw_types.h -t $out/include/
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index bb6e1b3c1736..036596dc7f5a 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -58,6 +58,7 @@ let
   );
 
   amnezia-xray = callPackage ./xray-lib.nix { };
+  libagw = callPackage ./libagw.nix { };
 
   # Amnezia Gateway (AGW) public keys for premium server list verification.
   # These build-time values are not published in the source repository and
@@ -84,7 +85,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amnezia-vpn";
-  version = "5.0.3.0";
+  version = "5.1.0.6";
 
   __structuredAttrs = true;
 
@@ -92,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amnezia-vpn";
     repo = "amnezia-client";
     tag = finalAttrs.version;
-    hash = "sha256-ryKvEy4Oj6PP0WTs+XWqHSVInrVhP0tZcQqgs7gHOls=";
+    hash = "sha256-o09F55FjmlBXtFTWwWmAOsea+56QlJiA4DuRFuBVtRI=";
     fetchSubmodules = true;
     # Preserve VCS metadata needed by the build before .git is removed.
     postCheckout = ''
@@ -128,6 +129,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace client/cmake/3rdparty.cmake \
       --replace-fail 'list(APPEND LIBS ssh::ssh)' 'list(APPEND LIBS ssh)'
 
+    # Use the Nix-built libagw instead of Conan's package.
+    substituteInPlace client/CMakeLists.txt \
+      --replace-fail 'find_package(libagw REQUIRED)' 'add_library(amnezia::libagw STATIC IMPORTED)
+    set_target_properties(amnezia::libagw PROPERTIES
+      IMPORTED_LOCATION "${libagw}/lib/libagw.a"
+      INTERFACE_INCLUDE_DIRECTORIES "${libagw}/include")'
+
     # The resolver script is installed in libexec instead of beside the GUI binary.
     substituteInPlace client/core/configurators/openVpnConfigurator.cpp \
       --replace-fail '.arg(qApp->applicationDirPath()))' ".arg(\"$out/libexec\"))"
@@ -180,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qt5compat
     kdePackages.qtbase
     kdePackages.qtdeclarative
+    kdePackages.qthttpserver
     kdePackages.qtremoteobjects
     kdePackages.qtsvg
     libsecret
