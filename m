From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cytoscape: fix JavaFX/OpenCL errors and runtime state on read-only store
Date: Wed, 21 Oct 2026 16:46:14 +0000
Message-ID: <576918.patch.ff3b3f7c1743@nixpkgs.nixlore.dev>
In-Reply-To: <576918@nixpkgs.nixlore.dev>
References: <576918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576918/commits/ff3b3f7c174395248ce37537781d521e4da23169
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cytoscape bundles JavaFX and self-extracts its native libraries to
~/.openjfx at run time, so they cannot be patched at build time.
Expose the needed GTK3/X11/libGL libs (derived via ldd of the extracted
libglass/libglassgtk3/libprism_es2) through LD_LIBRARY_PATH in the
wrapper; without this the JavaFX toolkit fails with
UnsatisfiedLinkError: libglassgtk3.so: libgthread-2.0.so.0
and JavaFX-backed panels break at runtime. Add ocl-icd so the optional
GPU plugin finds libOpenCL.so instead of throwing at every start.

Add runstate-to-homedir.patch:
* cytoscape.sh read Cytoscape.vmoptions from the install dir, so the
  file the existing gen_vmoptions patch generates in $HOME/.cytoscape
  was never found and the heap stayed pinned at the 1550M defaults.
* karaf wrote the running instance pid to $out/share/framework/instances
  ("Unable to create directory ..."); redirect it to ${KARAF_DATA}
  (already under $HOME).

These two write-to-install-dir bugs are upstream issues; the Arch AUR
package carries equivalent patches (by a821, 2024), derived
independently here while keeping nixpkgs' existing $HOME/.cytoscape
convention.

Tested on x86_64-linux with sandboxing: clean start-up log, JavaFX
panels work, OpenCL device detection works, instance.properties and
vmoptions land under $HOME. Both patches apply on the 3.10.5 tarball
(context derived on 3.10.4, so this cherry-picks to release branches).

Assisted-by: opencode (qwen3.8-flash)
---
 pkgs/by-name/cy/cytoscape/package.nix         | 46 +++++++++++++--
 .../cy/cytoscape/runstate-to-homedir.patch    | 59 +++++++++++++++++++
 2 files changed, 99 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/cy/cytoscape/runstate-to-homedir.patch

diff --git a/pkgs/by-name/cy/cytoscape/package.nix b/pkgs/by-name/cy/cytoscape/package.nix
index a2d323e4e5eb..f8ea612de648 100644
--- a/pkgs/by-name/cy/cytoscape/package.nix
+++ b/pkgs/by-name/cy/cytoscape/package.nix
@@ -1,13 +1,43 @@
 {
-  lib,
-  stdenv,
+  atk,
+  cairo,
+  coreutils,
   fetchurl,
-  openjdk17,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  lib,
+  libglvnd,
+  libx11,
+  libxtst,
+  libxxf86vm,
   makeWrapper,
+  ocl-icd,
+  openjdk17,
+  pango,
   replaceVars,
-  coreutils,
+  stdenv,
 }:
 
+let
+  # Cytoscape bundles JavaFX (framework/lib/openjfx/linux); its native
+  # libraries are extracted to ~/.openjfx at run time, so they cannot be
+  # patched at build time and must find their dependencies through
+  # LD_LIBRARY_PATH. libOpenCL is needed by the optional GPU (cycl) plugin.
+  runtimeLibs = [
+    atk
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    libglvnd
+    libx11
+    libxtst
+    libxxf86vm
+    ocl-icd
+    pango
+  ];
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cytoscape";
   version = "3.10.5";
@@ -23,10 +53,13 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./gen_vmoptions_to_homedir.patch {
       inherit coreutils;
     })
+    # Same for the karaf instance file, and teach the launcher to actually
+    # read the vmoptions from $HOME/.cytoscape.
+    ./runstate-to-homedir.patch
   ];
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ openjdk17 ];
+  buildInputs = [ openjdk17 ] ++ runtimeLibs;
 
   installPhase = ''
     mkdir -pv $out/{share,bin}
@@ -36,7 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     wrapProgram $out/share/cytoscape.sh \
       --set JAVA_HOME "${openjdk17}" \
-      --set JAVA  "${openjdk17}/bin/java"
+      --set JAVA  "${openjdk17}/bin/java" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
 
     chmod +x $out/bin/cytoscape
   '';
diff --git a/pkgs/by-name/cy/cytoscape/runstate-to-homedir.patch b/pkgs/by-name/cy/cytoscape/runstate-to-homedir.patch
new file mode 100644
index 000000000000..0ce085c4fb56
--- /dev/null
+++ b/pkgs/by-name/cy/cytoscape/runstate-to-homedir.patch
@@ -0,0 +1,59 @@
+Move Cytoscape run-time state out of the (read-only) installation directory:
+
+* cytoscape.sh: the existing gen_vmoptions_to_homedir.patch writes
+  Cytoscape.vmoptions to $HOME/.cytoscape, but the launcher still looked for
+  it next to the script ($out), so every start fell back to hardcoded 1550M
+  heap defaults. Read it from $HOME/.cytoscape instead.
+
+* framework/bin/karaf: karaf records the running instance in
+  ${KARAF_HOME}/instances (= $out/share/framework/instances), which fails on a
+  read-only store path ("Unable to create directory ..."). Use ${KARAF_DATA}
+  (already $HOME/CytoscapeConfiguration/3/karaf_data, created by
+  cytoscape.sh) instead.
+
+--- a/cytoscape.sh
++++ b/cytoscape.sh
+@@ -57,8 +57,7 @@
+ 	export JAVAFX_DIR="linux"
+ fi
+ 
+-#vm_options_path=$HOME/.cytoscape
+-vm_options_path=$script_path
++vm_options_path="$HOME/.cytoscape"
+ 
+ # Attempt to generate Cytoscape.vmoptions if it doesn't exist!
+ if [ ! -e "$vm_options_path/Cytoscape.vmoptions"  -a  -x "$script_path/gen_vmoptions.sh" ]; then
+--- a/framework/bin/karaf
++++ b/framework/bin/karaf
+@@ -108,10 +108,10 @@
+ 
+ checkRootInstance() {
+    ROOT_INSTANCE_RUNNING=false
+-   if [ -f "${KARAF_HOME}/instances/instance.properties" ];
++   if [ -f "${KARAF_DATA}/instances/instance.properties" ];
+    then
+-      ROOT_INSTANCE_PID=`sed -n -e '/item.0.pid/ s/.*\= *//p' "${KARAF_HOME}/instances/instance.properties"`
+-      ROOT_INSTANCE_NAME=`sed -n -e '/item.0.name/ s/.*\= *//p' "${KARAF_HOME}/instances/instance.properties"`
++      ROOT_INSTANCE_PID=`sed -n -e '/item.0.pid/ s/.*\= *//p' "${KARAF_DATA}/instances/instance.properties"`
++      ROOT_INSTANCE_NAME=`sed -n -e '/item.0.name/ s/.*\= *//p' "${KARAF_DATA}/instances/instance.properties"`
+       if [ "${ROOT_INSTANCE_PID}" -ne "0" ]; then
+           if ps -p "${ROOT_INSTANCE_PID}" > /dev/null
+           then
+@@ -324,7 +324,7 @@
+                     --add-exports=jdk.naming.rmi/com.sun.jndi.url.rmi=ALL-UNNAMED \
+                     --add-exports=java.rmi/sun.rmi.registry=ALL-UNNAMED \
+                     --add-exports=java.security.sasl/com.sun.security.sasl=ALL-UNNAMED \
+-                    -Dkaraf.instances="${KARAF_HOME}/instances" \
++                    -Dkaraf.instances="${KARAF_DATA}/instances" \
+                     -Dkaraf.home="${KARAF_HOME}" \
+                     -Dkaraf.base="${KARAF_BASE}" \
+                     -Dkaraf.data="${KARAF_DATA}" \
+@@ -342,7 +342,7 @@
+                 ${KARAF_EXEC} "${JAVA}" ${JAVA_OPTS} \
+                     -Djava.endorsed.dirs="${JAVA_ENDORSED_DIRS}" \
+                     -Djava.ext.dirs="${JAVA_EXT_DIRS}" \
+-                    -Dkaraf.instances="${KARAF_HOME}/instances" \
++                    -Dkaraf.instances="${KARAF_DATA}/instances" \
+                     -Dkaraf.home="${KARAF_HOME}" \
+                     -Dkaraf.base="${KARAF_BASE}" \
+                     -Dkaraf.data="${KARAF_DATA}" \
