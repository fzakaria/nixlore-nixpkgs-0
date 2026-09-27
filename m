From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/62] isabelleComponents.vampire: init
Date: Sun, 27 Sep 2026 12:05:04 +0000
Message-ID: <567461.patch.e73ecf204f01@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/e73ecf204f01c24de212e109e04a40ad618d93a5
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another example as to how an outside package can be made into an
isabelleComponent.
---
 pkgs/by-name/is/isabelle/package.nix          | 48 +++----------------
 .../vampire-add-install-directive.patch       | 11 -----
 .../is/isabelleComponents/components.nix      |  1 +
 .../vampire/add-install-directive.patch       | 11 +++++
 .../is/isabelleComponents/vampire/default.nix | 48 +++++++++++++++++++
 5 files changed, 67 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/is/isabelle/vampire-add-install-directive.patch
 create mode 100644 pkgs/by-name/is/isabelleComponents/vampire/add-install-directive.patch
 create mode 100644 pkgs/by-name/is/isabelleComponents/vampire/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 7f0a48d097dd..b664a1164db2 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -4,14 +4,12 @@
   callPackage,
   fetchurl,
   fetchFromGitHub,
-  gcc14Stdenv,
   coreutils,
   net-tools,
   openjdk21,
   scala_3,
   polyml,
   verit,
-  vampire,
   eprover-ho,
   cvc5,
   libpoly,
@@ -62,36 +60,6 @@ let
     buildFlags = [ "compiler" ];
   };
 
-  # Isabelle uses a branch of vampire that is not in the normal release line
-  # that adds support for higher order goals
-  vampireStdenv = if stdenv.hostPlatform.isLinux then gcc14Stdenv else stdenv;
-  vampire' =
-    (vampire.override {
-      stdenv = vampireStdenv;
-      enableZ3 = false;
-    }).overrideAttrs
-      (old: {
-        pname = "vampire-for-isabelle";
-        version = "4.8";
-
-        src = fetchFromGitHub {
-          owner = "vprover";
-          repo = "vampire";
-          tag = "v4.8HO4Sledgahammer";
-          hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
-        };
-
-        patches = [ ./vampire-add-install-directive.patch ];
-
-        postInstall = ''
-          mv $out/bin/vampire_rel $out/bin/vampire
-        '';
-
-        cmakeFlags = old.cmakeFlags ++ [
-          (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
-        ];
-      });
-
   sha1 = stdenv.mkDerivation {
     pname = "isabelle-sha1";
     version = "2024";
@@ -172,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     polyml'
     verit
-    vampire'
+    isabelleComponents.vampire
     eprover-ho
     net-tools
     cvc5'
@@ -214,12 +182,6 @@ stdenv.mkDerivation (finalAttrs: {
       E_VERSION=${eprover-ho.version}
     EOF
 
-    cat >contrib/vampire-*/etc/settings <<EOF
-      VAMPIRE_HOME=${vampire'}/bin
-      VAMPIRE_VERSION=${vampire'.version}
-      VAMPIRE_EXTRA_OPTIONS="--mode casc"
-    EOF
-
     cat >contrib/cvc5-*/etc/settings <<EOF
       CVC5_HOME=${cvc5'}
       CVC5_VERSION=${cvc5'.version}
@@ -247,12 +209,17 @@ stdenv.mkDerivation (finalAttrs: {
 
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
-    for comp in contrib/jdk* contrib/polyml-* contrib/verit-* contrib/vampire-* \
+    for comp in contrib/jdk* contrib/polyml-* contrib/verit-* \
                 contrib/e-* contrib/cvc5-* contrib/csdp-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
     rm -rf contrib/*/src
 
+    substituteInPlace etc/components \
+      --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}'
+
+    rm -rf contrib/vampire-4.8
+
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
 
@@ -356,7 +323,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
-    vampire = vampire';
     polyml = polyml';
     cvc5 = cvc5';
     sha1 = sha1;
diff --git a/pkgs/by-name/is/isabelle/vampire-add-install-directive.patch b/pkgs/by-name/is/isabelle/vampire-add-install-directive.patch
deleted file mode 100644
index 5be3502600b8..000000000000
--- a/pkgs/by-name/is/isabelle/vampire-add-install-directive.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -997,6 +997,8 @@ set_target_properties(vampire PROPERTIES
-   )
- configure_file(version.cpp.in version.cpp)
- 
-+install(TARGETS vampire)
-+
- if(CMAKE_BUILD_TYPE STREQUAL Release AND IPO)
-   message(STATUS "compiling Vampire with IPO: this might take a while")
-   set_property(TARGET obj PROPERTY INTERPROCEDURAL_OPTIMIZATION true)
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 6302e6ade2ba..90319424f402 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -2,4 +2,5 @@
 
 lib.makeScope newScope (self: {
   isabelle-linter = self.callPackage ./isabelle-linter { };
+  vampire = self.callPackage ./vampire { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/vampire/add-install-directive.patch b/pkgs/by-name/is/isabelleComponents/vampire/add-install-directive.patch
new file mode 100644
index 000000000000..5be3502600b8
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/vampire/add-install-directive.patch
@@ -0,0 +1,11 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -997,6 +997,8 @@ set_target_properties(vampire PROPERTIES
+   )
+ configure_file(version.cpp.in version.cpp)
+ 
++install(TARGETS vampire)
++
+ if(CMAKE_BUILD_TYPE STREQUAL Release AND IPO)
+   message(STATUS "compiling Vampire with IPO: this might take a while")
+   set_property(TARGET obj PROPERTY INTERPROCEDURAL_OPTIMIZATION true)
diff --git a/pkgs/by-name/is/isabelleComponents/vampire/default.nix b/pkgs/by-name/is/isabelleComponents/vampire/default.nix
new file mode 100644
index 000000000000..f774a86d2eed
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/vampire/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  pkgs,
+  stdenv,
+  gcc14Stdenv,
+  fetchFromGitHub,
+  vampireStdenv ? if stdenv.cc.isGNU then gcc14Stdenv else stdenv,
+  writeTextFile,
+}:
+
+(pkgs.vampire.override {
+  stdenv = vampireStdenv;
+  enableZ3 = false;
+}).overrideAttrs
+  (
+    finalAttrs: prevAttrs: {
+      version = "4.8";
+
+      # Isabelle uses a branch of vampire that is not in the normal release line
+      # that adds support for higher order goals
+      src = fetchFromGitHub {
+        owner = "vprover";
+        repo = "vampire";
+        tag = "v4.8HO4Sledgahammer";
+        hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
+      };
+
+      patches = [ ./add-install-directive.patch ];
+
+      postInstall = ''
+        mv $out/bin/vampire_rel $out/bin/vampire
+      '';
+
+      cmakeFlags = prevAttrs.cmakeFlags ++ [
+        (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
+      ];
+
+      passthru.settings = writeTextFile {
+        name = "vampire-settings";
+        text = ''
+          VAMPIRE_HOME=${finalAttrs.finalPackage}/bin
+          VAMPIRE_VERSION=${finalAttrs.version}
+          VAMPIRE_EXTRA_OPTIONS="--mode casc"
+        '';
+        destination = "/etc/settings";
+      };
+    }
+  )
