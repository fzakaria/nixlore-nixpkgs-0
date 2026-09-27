From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/62] isabelleComponents.cvc5: init at 1.2.0
Date: Sun, 27 Sep 2026 12:05:07 +0000
Message-ID: <567461.patch.2c8d8302bab8@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/2c8d8302bab8020317eb0a918a3a7f133f3b6522
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 41 ++-----------------
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/cvc5/default.nix    | 39 ++++++++++++++++++
 3 files changed, 44 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/cvc5/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index fc61ecd767f0..366e931903df 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -3,16 +3,12 @@
   stdenv,
   callPackage,
   fetchurl,
-  fetchFromGitHub,
   coreutils,
   net-tools,
   openjdk21,
   scala_3,
   verit,
   eprover-ho,
-  cvc5,
-  libpoly,
-  symfpu,
   csdp,
   rlwrap,
   perl,
@@ -36,28 +32,6 @@ let
   };
 
   platform = platforms."${stdenv.hostPlatform.system}";
-
-  cvc5' =
-    (cvc5.override {
-      libpoly = libpoly.overrideAttrs {
-        version = "0.2.0";
-        __intentionallyOverridingVersion = true;
-      };
-      symfpu = symfpu.overrideAttrs {
-        version = "0-unstable-2019-05-17";
-        __intentionallyOverridingVersion = true;
-      };
-    }).overrideAttrs
-      {
-        version = "1.2.0";
-        src = fetchFromGitHub {
-          owner = "cvc5";
-          repo = "cvc5";
-          tag = "cvc5-1.2.0";
-          hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
-        };
-      };
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
@@ -97,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.vampire
     eprover-ho
     net-tools
-    cvc5'
+    isabelleComponents.cvc5
     csdp
   ];
 
@@ -136,13 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
       E_VERSION=${eprover-ho.version}
     EOF
 
-    cat >contrib/cvc5-*/etc/settings <<EOF
-      CVC5_HOME=${cvc5'}
-      CVC5_VERSION=${cvc5'.version}
-      CVC5_SOLVER=${cvc5'}/bin/cvc5
-      CVC5_INSTALLED=yes
-    EOF
-
     cat >contrib/csdp-*/etc/settings <<EOF
       ISABELLE_CSDP=${csdp}/bin/csdp
     EOF
@@ -155,16 +122,17 @@ stdenv.mkDerivation (finalAttrs: {
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
     for comp in contrib/jdk* contrib/verit-* \
-                contrib/e-* contrib/cvc5-* contrib/csdp-*; do
+                contrib/e-* contrib/csdp-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
     rm -rf contrib/*/src
 
     substituteInPlace etc/components \
+      --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}'
 
-    rm -rf contrib/polyml-5.9.2-2 contrib/vampire-4.8
+    rm -rf contrib/cvc5-1.2.0-1 contrib/polyml-5.9.2-2 contrib/vampire-4.8
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -268,7 +236,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
-    cvc5 = cvc5';
     withComponents =
       f:
       let
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 33d561e4acee..143482189042 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -1,6 +1,7 @@
 { lib, newScope }:
 
 lib.makeScope newScope (self: {
+  cvc5 = self.callPackage ./cvc5 { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   polyml = self.callPackage ./polyml { };
   sha1 = self.callPackage ./sha1 { };
diff --git a/pkgs/by-name/is/isabelleComponents/cvc5/default.nix b/pkgs/by-name/is/isabelleComponents/cvc5/default.nix
new file mode 100644
index 000000000000..747023c651b3
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/cvc5/default.nix
@@ -0,0 +1,39 @@
+{
+  pkgs,
+  libpoly,
+  symfpu,
+  fetchFromGitHub,
+  writeTextFile,
+}:
+(pkgs.cvc5.override {
+  libpoly = libpoly.overrideAttrs {
+    version = "0.2.0";
+    __intentionallyOverridingVersion = true;
+  };
+  symfpu = symfpu.overrideAttrs {
+    version = "0-unstable-2019-05-17";
+    __intentionallyOverridingVersion = true;
+  };
+}).overrideAttrs
+  (
+    finalAttrs: prevAttrs: {
+      version = "1.2.0";
+      src = fetchFromGitHub {
+        owner = "cvc5";
+        repo = "cvc5";
+        tag = "cvc5-1.2.0";
+        hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
+      };
+
+      passthru.settings = writeTextFile {
+        name = "cvc5-settings";
+        text = ''
+          CVC5_HOME=${finalAttrs.finalPackage}
+          CVC5_VERSION=${finalAttrs.version}
+          CVC5_SOLVER=${finalAttrs.finalPackage}/bin/cvc5
+          CVC5_INSTALLED=yes
+        '';
+        destination = "/etc/settings";
+      };
+    }
+  )
