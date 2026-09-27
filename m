From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/62] isabelleComponents.jdk: init at 21.0.12.1+1
Date: Sun, 27 Sep 2026 12:05:08 +0000
Message-ID: <567461.patch.5eb00f92599b@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/5eb00f92599b074ba82de25ce4eba92af9479130
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix            | 17 +++++------------
 .../is/isabelleComponents/add-settings.nix      | 13 +++++++++++++
 .../is/isabelleComponents/components.nix        |  5 +++++
 .../is/isabelleComponents/jdk/default.nix       | 10 ++++++++++
 4 files changed, 33 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/add-settings.nix
 create mode 100644 pkgs/by-name/is/isabelleComponents/jdk/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 366e931903df..55f2b7c1b2d5 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -5,7 +5,6 @@
   fetchurl,
   coreutils,
   net-tools,
-  openjdk21,
   scala_3,
   verit,
   eprover-ho,
@@ -23,8 +22,6 @@
 }:
 
 let
-  java = openjdk21;
-
   platforms = {
     x86_64-linux = "x86_64-linux";
     aarch64-linux = "arm64-linux";
@@ -57,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
       };
 
   nativeBuildInputs = [
-    java
+    isabelleComponents.jdk
     copyDesktopItems
     writableTmpDirAsHomeHook
   ]
@@ -114,14 +111,9 @@ stdenv.mkDerivation (finalAttrs: {
       ISABELLE_CSDP=${csdp}/bin/csdp
     EOF
 
-    cat >contrib/jdk*/etc/settings <<EOF
-      ISABELLE_JAVA_PLATFORM=${stdenv.system}
-      ISABELLE_JDK_HOME=${java}
-    EOF
-
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
-    for comp in contrib/jdk* contrib/verit-* \
+    for comp in contrib/verit-* \
                 contrib/e-* contrib/csdp-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
@@ -129,10 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace etc/components \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
+      --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}'
 
-    rm -rf contrib/cvc5-1.2.0-1 contrib/polyml-5.9.2-2 contrib/vampire-4.8
+    rm -rf contrib/cvc5-1.2.0-1 contrib/jdk-21.0.9 contrib/polyml-5.9.2-2 contrib/vampire-4.8
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -159,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     for d in contrib/kodkodi-*/jni/${platform}; do
       patchelf --set-rpath "${
         lib.concatStringsSep ":" [
-          "${java}/lib/openjdk/lib/server"
+          "${isabelleComponents.jdk}/lib/openjdk/lib/server"
           "${lib.getLib stdenv.cc.cc}/lib"
         ]
       }" $d/*.so
diff --git a/pkgs/by-name/is/isabelleComponents/add-settings.nix b/pkgs/by-name/is/isabelleComponents/add-settings.nix
new file mode 100644
index 000000000000..da0461f39f20
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/add-settings.nix
@@ -0,0 +1,13 @@
+{ writeTextFile }:
+
+package: fnText:
+
+package.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    passthru.settings = writeTextFile {
+      name = "${finalAttrs.pname or finalAttrs.name}-settings";
+      text = fnText finalAttrs;
+      destination = "/etc/settings";
+    };
+  }
+)
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 143482189042..3b5a5e3ebe6b 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -1,8 +1,13 @@
 { lib, newScope }:
 
 lib.makeScope newScope (self: {
+  # Helpers
+  addSettings = self.callPackage ./add-settings.nix { };
+
+  # Components
   cvc5 = self.callPackage ./cvc5 { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
+  jdk = self.callPackage ./jdk { };
   polyml = self.callPackage ./polyml { };
   sha1 = self.callPackage ./sha1 { };
   vampire = self.callPackage ./vampire { };
diff --git a/pkgs/by-name/is/isabelleComponents/jdk/default.nix b/pkgs/by-name/is/isabelleComponents/jdk/default.nix
new file mode 100644
index 000000000000..fe9a22ad9cc8
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/jdk/default.nix
@@ -0,0 +1,10 @@
+{
+  openjdk21,
+  stdenv,
+  addSettings,
+}:
+
+addSettings openjdk21 (finalAttrs: ''
+  ISABELLE_JAVA_PLATFORM=${stdenv.hostPlatform.system}
+  ISABELLE_JDK_HOME=${finalAttrs.finalPackage}
+'')
