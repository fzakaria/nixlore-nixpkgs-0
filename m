From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] felix{,_remoteshell}: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:55 +0000
Message-ID: <482587.patch.9606b30ecd97@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/9606b30ecd97e7acc8396ee0d89580055c5aab32
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/fe/felix/package.nix             | 27 +++++++++++++++++++
 pkgs/by-name/fe/felix_remoteshell/package.nix | 14 ++++++++++
 pkgs/servers/felix/default.nix                | 27 -------------------
 pkgs/servers/felix/remoteshell.nix            | 14 ----------
 pkgs/top-level/all-packages.nix               |  4 ---
 5 files changed, 41 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/fe/felix/package.nix
 create mode 100644 pkgs/by-name/fe/felix_remoteshell/package.nix
 delete mode 100644 pkgs/servers/felix/default.nix
 delete mode 100644 pkgs/servers/felix/remoteshell.nix

diff --git a/pkgs/by-name/fe/felix/package.nix b/pkgs/by-name/fe/felix/package.nix
new file mode 100644
index 000000000000..a519acb070c7
--- /dev/null
+++ b/pkgs/by-name/fe/felix/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apache-felix";
+  version = "7.0.5";
+  src = fetchurl {
+    url = "mirror://apache/felix/org.apache.felix.main.distribution-${version}.tar.gz";
+    sha256 = "sha256-N9mbkIzMkMV2RLONv15EiosJxMU9iEJvwPWEauPIEe8=";
+  };
+  buildCommand = ''
+    tar xfvz $src
+    cd felix-framework-*
+    mkdir -p $out
+    cp -av * $out
+  '';
+  meta = {
+    description = "OSGi gateway";
+    homepage = "https://felix.apache.org";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    mainProgram = "felix.jar";
+  };
+}
diff --git a/pkgs/by-name/fe/felix_remoteshell/package.nix b/pkgs/by-name/fe/felix_remoteshell/package.nix
new file mode 100644
index 000000000000..7d8bbdf5b197
--- /dev/null
+++ b/pkgs/by-name/fe/felix_remoteshell/package.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "1.1.2";
+  pname = "apache-felix-remoteshell-bundle";
+  src = fetchurl {
+    url = "http://apache.proserve.nl/felix/org.apache.felix.shell.remote-${version}.jar";
+    sha256 = "147zw5ppn98wfl3pr32isyb267xm3gwsvdfdvjr33m9g2v1z69aq";
+  };
+  buildCommand = ''
+    mkdir -p $out/bundle
+    cp ${src} $out/bundle/org.apache.felix.shell.remote-${version}.jar
+  '';
+}
diff --git a/pkgs/servers/felix/default.nix b/pkgs/servers/felix/default.nix
deleted file mode 100644
index a519acb070c7..000000000000
--- a/pkgs/servers/felix/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apache-felix";
-  version = "7.0.5";
-  src = fetchurl {
-    url = "mirror://apache/felix/org.apache.felix.main.distribution-${version}.tar.gz";
-    sha256 = "sha256-N9mbkIzMkMV2RLONv15EiosJxMU9iEJvwPWEauPIEe8=";
-  };
-  buildCommand = ''
-    tar xfvz $src
-    cd felix-framework-*
-    mkdir -p $out
-    cp -av * $out
-  '';
-  meta = {
-    description = "OSGi gateway";
-    homepage = "https://felix.apache.org";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    mainProgram = "felix.jar";
-  };
-}
diff --git a/pkgs/servers/felix/remoteshell.nix b/pkgs/servers/felix/remoteshell.nix
deleted file mode 100644
index 7d8bbdf5b197..000000000000
--- a/pkgs/servers/felix/remoteshell.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  version = "1.1.2";
-  pname = "apache-felix-remoteshell-bundle";
-  src = fetchurl {
-    url = "http://apache.proserve.nl/felix/org.apache.felix.shell.remote-${version}.jar";
-    sha256 = "147zw5ppn98wfl3pr32isyb267xm3gwsvdfdvjr33m9g2v1z69aq";
-  };
-  buildCommand = ''
-    mkdir -p $out/bundle
-    cp ${src} $out/bundle/org.apache.felix.shell.remote-${version}.jar
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3dafa553e1c6..86fc01636272 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8591,10 +8591,6 @@ with pkgs;
     withExtraLuaPackages = _: [ ];
   };
 
-  felix = callPackage ../servers/felix { };
-
-  felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
-
   inherit (callPackages ../servers/firebird { })
     firebird_4
     firebird_3
