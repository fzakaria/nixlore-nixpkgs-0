From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/62] isabelleComponents.verit: init at 2021.06.2
Date: Sun, 27 Sep 2026 12:05:09 +0000
Message-ID: <567461.patch.f40d00eb1d09@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/f40d00eb1d09106bf148def278108ee0e155cfa8
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix             | 16 ++++++----------
 .../by-name/is/isabelleComponents/components.nix |  1 +
 .../is/isabelleComponents/verit/default.nix      |  9 +++++++++
 3 files changed, 16 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/verit/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 55f2b7c1b2d5..c09067a4fa15 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -6,7 +6,6 @@
   coreutils,
   net-tools,
   scala_3,
-  verit,
   eprover-ho,
   csdp,
   rlwrap,
@@ -64,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     isabelleComponents.polyml
-    verit
+    isabelleComponents.verit
     isabelleComponents.vampire
     eprover-ho
     net-tools
@@ -98,10 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/Pure/ML/ml_settings.scala \
       --replace-fail 'polyml_home + Path.basic(ml_platform)' 'Path.explode("${isabelleComponents.polyml}/bin")'
 
-    cat >contrib/verit-*/etc/settings <<EOF
-      ISABELLE_VERIT=${verit}/bin/veriT
-    EOF
-
     cat >contrib/e-*/etc/settings <<EOF
       E_HOME=${eprover-ho}/bin
       E_VERSION=${eprover-ho.version}
@@ -113,8 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
-    for comp in contrib/verit-* \
-                contrib/e-* contrib/csdp-*; do
+    for comp in contrib/e-* contrib/csdp-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
     rm -rf contrib/*/src
@@ -123,9 +117,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
-      --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}'
+      --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
+      --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}'
 
-    rm -rf contrib/cvc5-1.2.0-1 contrib/jdk-21.0.9 contrib/polyml-5.9.2-2 contrib/vampire-4.8
+    rm -rf contrib/cvc5-1.2.0-1 contrib/jdk-21.0.9 contrib/polyml-5.9.2-2 \
+           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 3b5a5e3ebe6b..24fd347a8d0a 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -11,4 +11,5 @@ lib.makeScope newScope (self: {
   polyml = self.callPackage ./polyml { };
   sha1 = self.callPackage ./sha1 { };
   vampire = self.callPackage ./vampire { };
+  verit = self.callPackage ./verit { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/verit/default.nix b/pkgs/by-name/is/isabelleComponents/verit/default.nix
new file mode 100644
index 000000000000..826f164ee129
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/verit/default.nix
@@ -0,0 +1,9 @@
+{
+  pkgs,
+  addSettings,
+  lib,
+}:
+
+addSettings pkgs.verit (finalAttrs: ''
+  ISABELLE_VERIT=${lib.getExe' finalAttrs.finalPackage "veriT"}
+'')
