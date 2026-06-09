From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] spoofer: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:02 +0000
Message-ID: <529731.patch.4eeb359f65cd@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/4eeb359f65cdff75c10207770d59021b2e0ad648
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoofer/package.nix       | 59 +++++++++++++++++++++++
 pkgs/tools/networking/spoofer/default.nix | 59 -----------------------
 pkgs/top-level/all-packages.nix           |  4 --
 3 files changed, 59 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/sp/spoofer/package.nix
 delete mode 100644 pkgs/tools/networking/spoofer/default.nix

diff --git a/pkgs/by-name/sp/spoofer/package.nix b/pkgs/by-name/sp/spoofer/package.nix
new file mode 100644
index 000000000000..c4d5f26a4d9f
--- /dev/null
+++ b/pkgs/by-name/sp/spoofer/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  protobuf_21,
+  openssl,
+  libpcap,
+  traceroute,
+  withGUI ? false,
+  qt5,
+}:
+
+let
+  inherit (lib) optional;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spoofer";
+  version = "1.4.13";
+
+  src = fetchurl {
+    url = "https://www.caida.org/projects/spoofer/downloads/spoofer-${finalAttrs.version}.tar.gz";
+    hash = "sha256-n3B2yAckbcm2kyv5QzBGh4nvKa0S/+EbGCxe0eyWG1U=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    protobuf_21
+    libpcap
+    traceroute
+  ]
+  ++ optional withGUI qt5.qtbase;
+
+  dontWrapQtApps = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.caida.org/projects/spoofer";
+    description = "Assess and report on deployment of source address validation";
+    longDescription = ''
+      Spoofer is a new client-server system for Windows, MacOS, and
+      UNIX-like systems that periodically tests a network's ability to
+      both send and receive packets with forged source IP addresses
+      (spoofed packets). This can be used to produce reports and
+      visualizations to inform operators, response teams, and policy
+      analysts. The system measures different types of forged
+      addresses, including private and neighboring addresses.  The
+      test results allows to analyze characteristics of networks
+      deploying source address validation (e.g., network location,
+      business type).
+    '';
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "spoofer-prober";
+  };
+})
diff --git a/pkgs/tools/networking/spoofer/default.nix b/pkgs/tools/networking/spoofer/default.nix
deleted file mode 100644
index f5520158c93e..000000000000
--- a/pkgs/tools/networking/spoofer/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  protobuf,
-  openssl,
-  libpcap,
-  traceroute,
-  withGUI ? false,
-  qt5,
-}:
-
-let
-  inherit (lib) optional;
-in
-
-stdenv.mkDerivation rec {
-  pname = "spoofer";
-  version = "1.4.13";
-
-  src = fetchurl {
-    url = "https://www.caida.org/projects/spoofer/downloads/${pname}-${version}.tar.gz";
-    sha256 = "sha256-n3B2yAckbcm2kyv5QzBGh4nvKa0S/+EbGCxe0eyWG1U=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    protobuf
-    libpcap
-    traceroute
-  ]
-  ++ optional withGUI qt5.qtbase;
-
-  dontWrapQtApps = true;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://www.caida.org/projects/spoofer";
-    description = "Assess and report on deployment of source address validation";
-    longDescription = ''
-      Spoofer is a new client-server system for Windows, MacOS, and
-      UNIX-like systems that periodically tests a network's ability to
-      both send and receive packets with forged source IP addresses
-      (spoofed packets). This can be used to produce reports and
-      visualizations to inform operators, response teams, and policy
-      analysts. The system measures different types of forged
-      addresses, including private and neighboring addresses.  The
-      test results allows to analyze characteristics of networks
-      deploying source address validation (e.g., network location,
-      business type).
-    '';
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "spoofer-prober";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58ecd135c2cb..bbf5b4e2a9da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5539,10 +5539,6 @@ with pkgs;
     flex = flex_2_5_35;
   };
 
-  spoofer = callPackage ../tools/networking/spoofer {
-    protobuf = protobuf_21;
-  };
-
   sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
 
   sqlmap = with python3Packages; toPythonApplication sqlmap;
