From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] gprbuild: package and patch gprconfig-kb
Date: Thu, 09 Jul 2026 10:25:16 +0000
Message-ID: <539937.patch.91ea81b5436c@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937/commits/91ea81b5436c608641b969ebd15ae1246ae8337d
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream assumes the platform is named aarch64-darwin, while nixpkgs
uses arm64-darwin.
---
 .../development/ada-modules/gprbuild/boot.nix | 60 ++++++++++---------
 .../gprbuild/gprconfig_kb-darwin.patch        | 49 +++++++++++++++
 2 files changed, 80 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/ada-modules/gprbuild/gprconfig_kb-darwin.patch

diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
index f23628f37b7a..ff7b5a17c708 100644
--- a/pkgs/development/ada-modules/gprbuild/boot.nix
+++ b/pkgs/development/ada-modules/gprbuild/boot.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  applyPatches,
   fetchFromGitHub,
   fetchpatch2,
   gnat,
@@ -11,15 +12,36 @@
 let
   version = "25.0.0";
 
-  gprConfigKbSrc = fetchFromGitHub {
-    name = "gprconfig-kb-${version}-src";
-    owner = "AdaCore";
-    repo = "gprconfig_kb";
-    rev = "v${version}";
-    sha256 = "09x1njq0i0z7fbwg0mg39r5ghy7369avbqvdycfj67lpmw17gb1r";
+  gprconfig_kb = applyPatches {
+    src = fetchFromGitHub {
+      owner = "AdaCore";
+      repo = "gprconfig_kb";
+      tag = "v${version}";
+      hash = "sha256-Oax3Aq+XHiMd823jtVUy43j4Sk7jVfD4cueDCLC0oSc=";
+    };
+
+    patches = [
+      ./gprconfig_kb-darwin.patch
+    ];
+
+    postPatch = ''
+      # Install custom compiler description which can detect nixpkgs'
+      # GNAT wrapper as a proper Ada compiler. The default compiler
+      # description expects the runtime library to be installed in
+      # the same prefix which isn't the case for nixpkgs. As a
+      # result, it would detect the unwrapped GNAT as a proper
+      # compiler which is unable to produce working binaries.
+      #
+      # Our compiler description is very similar to the upstream
+      # GNAT description except that we use a symlink in $out/nix-support
+      # created by the cc-wrapper to find the associated runtime
+      # libraries and use gnatmake instead of gnatls to find GNAT's
+      # bin directory.
+
+      install -m644 ${./nixpkgs-gnat.xml} db/nixpkgs-gnat.xml
+    '';
   };
 in
-
 stdenv.mkDerivation {
   pname = "gprbuild-boot";
   inherit version;
@@ -29,7 +51,7 @@ stdenv.mkDerivation {
     owner = "AdaCore";
     repo = "gprbuild";
     rev = "v${version}";
-    sha256 = "1mqsmc0q5bzg8223ls18kbvaz6mhzjz7ik8d3sqhhn24c0j6wjaw";
+    hash = "sha256-XEluJGBEWAixHg3NeL78sJqv9pooaDqEQO+vggGrGtc=";
   };
 
   nativeBuildInputs = [
@@ -84,23 +106,9 @@ stdenv.mkDerivation {
 
     ./bootstrap.sh \
       --with-xmlada=${xmlada.src} \
-      --with-kb=${gprConfigKbSrc} \
+      --with-kb=${gprconfig_kb} \
       --prefix=$out
 
-    # Install custom compiler description which can detect nixpkgs'
-    # GNAT wrapper as a proper Ada compiler. The default compiler
-    # description expects the runtime library to be installed in
-    # the same prefix which isn't the case for nixpkgs. As a
-    # result, it would detect the unwrapped GNAT as a proper
-    # compiler which is unable to produce working binaries.
-    #
-    # Our compiler description is very similar to the upstream
-    # GNAT description except that we use a symlink in $out/nix-support
-    # created by the cc-wrapper to find the associated runtime
-    # libraries and use gnatmake instead of gnatls to find GNAT's
-    # bin directory.
-    install -m644 ${./nixpkgs-gnat.xml} $out/share/gprconfig/nixpkgs-gnat.xml
-
     runHook postInstall
   '';
 
@@ -110,11 +118,5 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.sternenseemann ];
     platforms = lib.platforms.all;
-    # gprbuild-boot builds on darwin, but `gprconfig` stack overflows whenever
-    # it runs during the enumeration of available toolchains
-    # This doesn't seem to be a problem with our compiler definition `./nixpkgs-gnat.xml`
-    # as a gprbuild system without that configuration also stack faults.
-    # Maybe a linker issue?
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/development/ada-modules/gprbuild/gprconfig_kb-darwin.patch b/pkgs/development/ada-modules/gprbuild/gprconfig_kb-darwin.patch
new file mode 100644
index 000000000000..cbb62339c1c7
--- /dev/null
+++ b/pkgs/development/ada-modules/gprbuild/gprconfig_kb-darwin.patch
@@ -0,0 +1,49 @@
+--- a/db/fallback_targets.xml
++++ b/db/fallback_targets.xml
+@@ -14,6 +14,7 @@
+   <fallback_targets>
+     <target>x86_64-darwin</target>
+     <target>aarch64-darwin</target>
++    <target>arm64-darwin</target>
+   </fallback_targets>
+ 
+ </gprconfig>
+diff --git a/db/linker.xml b/db/linker.xml
+index e2489e88..0aa264e6 100644
+--- a/db/linker.xml
++++ b/db/linker.xml
+@@ -1207,6 +1207,7 @@
+        <target name="^powerpc-.*darwin.*$" />
+        <target name="^x86_64-.*darwin.*$" />
+        <target name="^aarch64-.*darwin.*$" />
++       <target name="^arm64-.*darwin.*$" />
+     </targets>
+     <config>
+    for Library_Builder use "${GPRCONFIG_PREFIX}libexec/gprbuild/gprlib";
+@@ -1242,6 +1243,8 @@
+        <target name="^i.86-.*darwin.*$" />
+        <target name="^powerpc-.*darwin.*$" />
+        <target name="^x86_64-.*darwin.*$" />
++       <target name="^aarch64.*darwin.*$" />
++       <target name="^arm64.*darwin.*$" />
+     </targets>
+     <config>
+     for Library_Rpath_Options ("C++") use ("-print-file-name=libstdc++.dylib");
+diff --git a/db/targetset.xml b/db/targetset.xml
+index 3fdda73e..a096e392 100644
+--- a/db/targetset.xml
++++ b/db/targetset.xml
+@@ -129,6 +129,13 @@
+     <target>x86_64-.*windows-gnu</target>
+   </targetset>
+ 
++  <!-- arm64-darwin -->
++  <targetset canonical="arm64-darwin">
++    <target>arm64-ios</target>
++    <target>arm64-darwin</target>
++    <target>arm64.*-darwin.*</target>
++  </targetset>
++
+   <!-- aarch64-darwin (iOS 64bit) -->
+   <targetset canonical="aarch64-darwin">
+     <target>aarch64-ios</target>
