From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] non: migrate to by-name
Date: Wed, 01 Jul 2026 07:41:09 +0000
Message-ID: <537310.patch.c1c08336a263@nixpkgs.nixlore.dev>
In-Reply-To: <537310@nixpkgs.nixlore.dev>
References: <537310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537310/commits/c1c08336a2639ec2d3adf84bd3f6779df9b07953
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/non/default.nix | 62 -----------------------
 pkgs/by-name/no/non/package.nix         | 67 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 67 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/audio/non/default.nix
 create mode 100644 pkgs/by-name/no/non/package.nix

diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
deleted file mode 100644
index 8bc2b9e633d8..000000000000
--- a/pkgs/applications/audio/non/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  python3,
-  cairo,
-  libjpeg,
-  ntk,
-  libjack2,
-  libsndfile,
-  ladspa-header,
-  liblo,
-  libsigcxx,
-  lrdf,
-  wafHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "non";
-  version = "unstable-2021-01-28";
-  src = fetchFromGitHub {
-    owner = "linuxaudio";
-    repo = "non";
-    rev = "cdad26211b301d2fad55a26812169ab905b85bbb";
-    sha256 = "sha256-iMJNMDytNXpEkUhL0RILSd25ixkm8HL/edtOZta0Pf4=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wafHook
-  ];
-  buildInputs = [
-    python3
-    cairo
-    libjpeg
-    ntk
-    libjack2
-    libsndfile
-    ladspa-header
-    liblo
-    libsigcxx
-    lrdf
-  ];
-
-  # NOTE: non provides its own waf script that is incompatible with new
-  # python versions. If the script is not present, wafHook will install
-  # a compatible version from nixpkgs.
-  prePatch = ''
-    rm waf
-  '';
-
-  env.CXXFLAGS = "-std=c++14";
-
-  meta = {
-    description = "Lightweight and lightning fast modular Digital Audio Workstation";
-    homepage = "http://non.tuxfamily.org";
-    license = lib.licenses.lgpl21;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.nico202 ];
-  };
-}
diff --git a/pkgs/by-name/no/non/package.nix b/pkgs/by-name/no/non/package.nix
new file mode 100644
index 000000000000..aad1eee48a15
--- /dev/null
+++ b/pkgs/by-name/no/non/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  cairo,
+  libjpeg,
+  ntk,
+  libjack2,
+  libsndfile,
+  ladspa-header,
+  liblo,
+  libsigcxx,
+  lrdf,
+  waf,
+}:
+
+let
+  wafHook = (waf.override { extraTools = [ "gccdeps" ]; }).hook;
+in
+stdenv.mkDerivation {
+  pname = "non";
+  version = "unstable-2021-01-28";
+
+  src = fetchFromGitHub {
+    owner = "linuxaudio";
+    repo = "non";
+    rev = "cdad26211b301d2fad55a26812169ab905b85bbb";
+    hash = "sha256-iMJNMDytNXpEkUhL0RILSd25ixkm8HL/edtOZta0Pf4=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wafHook
+  ];
+
+  buildInputs = [
+    python3
+    cairo
+    libjpeg
+    ntk
+    libjack2
+    libsndfile
+    ladspa-header
+    liblo
+    libsigcxx
+    lrdf
+  ];
+
+  # NOTE: non provides its own waf script that is incompatible with new
+  # python versions. If the script is not present, wafHook will install
+  # a compatible version from nixpkgs.
+  prePatch = ''
+    rm waf
+  '';
+
+  env.CXXFLAGS = "-std=c++14";
+
+  meta = {
+    description = "Lightweight and lightning fast modular Digital Audio Workstation";
+    homepage = "http://non.tuxfamily.org";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.nico202 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5388f98c2637..5c7efee4fdaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6366,10 +6366,6 @@ with pkgs;
   ngtcp2 = callPackage ../development/libraries/ngtcp2 { };
   ngtcp2-gnutls = callPackage ../development/libraries/ngtcp2/gnutls.nix { };
 
-  non = callPackage ../applications/audio/non {
-    wafHook = (waf.override { extraTools = [ "gccdeps" ]; }).hook;
-  };
-
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss = nss_esr;
