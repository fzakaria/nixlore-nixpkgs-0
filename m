From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/40] cytoscape: move to by-name
Date: Thu, 21 Aug 2025 16:51:26 +0000
Message-ID: <435614.patch.aa1a6c5d2e00@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/aa1a6c5d2e007c2e5b0a2e647394ee428403cda3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/cytoscape/default.nix        | 52 -------------------
 .../cytoscape/gen_vmoptions_to_homedir.patch  | 19 -------
 .../cytoscape/gen_vmoptions_to_homedir.patch  | 19 +++++++
 pkgs/by-name/cy/cytoscape/package.nix         | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 71 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/cytoscape/default.nix
 delete mode 100644 pkgs/applications/science/misc/cytoscape/gen_vmoptions_to_homedir.patch
 create mode 100644 pkgs/by-name/cy/cytoscape/gen_vmoptions_to_homedir.patch
 create mode 100644 pkgs/by-name/cy/cytoscape/package.nix

diff --git a/pkgs/applications/science/misc/cytoscape/default.nix b/pkgs/applications/science/misc/cytoscape/default.nix
deleted file mode 100644
index 9be37db1b6d0..000000000000
--- a/pkgs/applications/science/misc/cytoscape/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jre,
-  makeWrapper,
-  replaceVars,
-  coreutils,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cytoscape";
-  version = "3.10.3";
-
-  src = fetchurl {
-    url = "https://github.com/cytoscape/cytoscape/releases/download/${version}/${pname}-unix-${version}.tar.gz";
-    sha256 = "sha256-62i3F6uGNoC8z55iUIYQDAimWcQocsZ52USdpruZRLQ=";
-  };
-
-  patches = [
-    # By default, gen_vmoptions.sh tries to store custom options in $out/share
-    # at run time. This patch makes sure $HOME is used instead.
-    (replaceVars ./gen_vmoptions_to_homedir.patch {
-      inherit coreutils;
-    })
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre ];
-
-  installPhase = ''
-    mkdir -pv $out/{share,bin}
-    cp -Rv * $out/share/
-
-    ln -s $out/share/cytoscape.sh $out/bin/cytoscape
-
-    wrapProgram $out/share/cytoscape.sh \
-      --set JAVA_HOME "${jre}" \
-      --set JAVA  "${jre}/bin/java"
-
-    chmod +x $out/bin/cytoscape
-  '';
-
-  meta = {
-    homepage = "http://www.cytoscape.org";
-    description = "General platform for complex network analysis and visualization";
-    mainProgram = "cytoscape";
-    license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.mimame ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/science/misc/cytoscape/gen_vmoptions_to_homedir.patch b/pkgs/applications/science/misc/cytoscape/gen_vmoptions_to_homedir.patch
deleted file mode 100644
index e31681e8541f..000000000000
--- a/pkgs/applications/science/misc/cytoscape/gen_vmoptions_to_homedir.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff -Nur a/gen_vmoptions.sh b/gen_vmoptions.sh
---- a/gen_vmoptions.sh	2020-03-30 21:57:47.000000000 +0100
-+++ b/gen_vmoptions.sh	2020-05-05 09:49:57.974989824 +0100
-@@ -1,13 +1,10 @@
- #!/bin/sh
- # Generates the Cytoscape.vmoptions file
- 
--script_path="$(dirname -- $0)"
--
--#vm_options_path="$HOME/.cytoscape"
--vm_options_path=$script_path
-+vm_options_path="$HOME/.cytoscape"
- 
- if [ ! -e $vm_options_path ]; then
--    /bin/mkdir $vm_options_path
-+    @coreutils@/bin/mkdir $vm_options_path
- fi
- 
- # Determine amount of physical memory present:
diff --git a/pkgs/by-name/cy/cytoscape/gen_vmoptions_to_homedir.patch b/pkgs/by-name/cy/cytoscape/gen_vmoptions_to_homedir.patch
new file mode 100644
index 000000000000..e31681e8541f
--- /dev/null
+++ b/pkgs/by-name/cy/cytoscape/gen_vmoptions_to_homedir.patch
@@ -0,0 +1,19 @@
+diff -Nur a/gen_vmoptions.sh b/gen_vmoptions.sh
+--- a/gen_vmoptions.sh	2020-03-30 21:57:47.000000000 +0100
++++ b/gen_vmoptions.sh	2020-05-05 09:49:57.974989824 +0100
+@@ -1,13 +1,10 @@
+ #!/bin/sh
+ # Generates the Cytoscape.vmoptions file
+ 
+-script_path="$(dirname -- $0)"
+-
+-#vm_options_path="$HOME/.cytoscape"
+-vm_options_path=$script_path
++vm_options_path="$HOME/.cytoscape"
+ 
+ if [ ! -e $vm_options_path ]; then
+-    /bin/mkdir $vm_options_path
++    @coreutils@/bin/mkdir $vm_options_path
+ fi
+ 
+ # Determine amount of physical memory present:
diff --git a/pkgs/by-name/cy/cytoscape/package.nix b/pkgs/by-name/cy/cytoscape/package.nix
new file mode 100644
index 000000000000..42b13f74000f
--- /dev/null
+++ b/pkgs/by-name/cy/cytoscape/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openjdk17,
+  makeWrapper,
+  replaceVars,
+  coreutils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cytoscape";
+  version = "3.10.3";
+
+  src = fetchurl {
+    url = "https://github.com/cytoscape/cytoscape/releases/download/${version}/${pname}-unix-${version}.tar.gz";
+    sha256 = "sha256-62i3F6uGNoC8z55iUIYQDAimWcQocsZ52USdpruZRLQ=";
+  };
+
+  patches = [
+    # By default, gen_vmoptions.sh tries to store custom options in $out/share
+    # at run time. This patch makes sure $HOME is used instead.
+    (replaceVars ./gen_vmoptions_to_homedir.patch {
+      inherit coreutils;
+    })
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ openjdk17 ];
+
+  installPhase = ''
+    mkdir -pv $out/{share,bin}
+    cp -Rv * $out/share/
+
+    ln -s $out/share/cytoscape.sh $out/bin/cytoscape
+
+    wrapProgram $out/share/cytoscape.sh \
+      --set JAVA_HOME "${openjdk17}" \
+      --set JAVA  "${openjdk17}/bin/java"
+
+    chmod +x $out/bin/cytoscape
+  '';
+
+  meta = {
+    homepage = "http://www.cytoscape.org";
+    description = "General platform for complex network analysis and visualization";
+    mainProgram = "cytoscape";
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.mimame ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a39f82402cec..dacc4a7d7ffd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15250,10 +15250,6 @@ with pkgs;
 
   convertall = qt5.callPackage ../applications/science/misc/convertall { };
 
-  cytoscape = callPackage ../applications/science/misc/cytoscape {
-    jre = openjdk17;
-  };
-
   faissWithCuda = faiss.override {
     cudaSupport = true;
   };
