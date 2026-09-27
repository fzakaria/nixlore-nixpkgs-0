From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/62] isabelleComponents.e: init at 3.2
Date: Sun, 27 Sep 2026 12:05:11 +0000
Message-ID: <567461.patch.1fa715de0e8d@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/1fa715de0e8d4d2ba88c3e65dc194f20f58818ac
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix             | 16 +++-------------
 .../by-name/is/isabelleComponents/components.nix |  1 +
 pkgs/by-name/is/isabelleComponents/e/default.nix |  6 ++++++
 3 files changed, 10 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/e/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 96ce874338b0..49ad873b2b70 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -6,7 +6,6 @@
   coreutils,
   net-tools,
   scala_3,
-  eprover-ho,
   rlwrap,
   perl,
   procps,
@@ -64,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.polyml
     isabelleComponents.verit
     isabelleComponents.vampire
-    eprover-ho
+    isabelleComponents.e
     net-tools
     isabelleComponents.cvc5
     isabelleComponents.csdp
@@ -96,27 +95,18 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/Pure/ML/ml_settings.scala \
       --replace-fail 'polyml_home + Path.basic(ml_platform)' 'Path.explode("${isabelleComponents.polyml}/bin")'
 
-    cat >contrib/e-*/etc/settings <<EOF
-      E_HOME=${eprover-ho}/bin
-      E_VERSION=${eprover-ho.version}
-    EOF
-
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
-    for comp in contrib/e-*; do
-      rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
-    done
-    rm -rf contrib/*/src
-
     substituteInPlace etc/components \
       --replace-fail 'contrib/csdp-6.1.1-1' '${isabelleComponents.csdp.settings}' \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
+      --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}'
 
-    rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/jdk-21.0.9 \
+    rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
            contrib/polyml-5.9.2-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3
 
     substituteInPlace lib/Tools/env \
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index bbabced9411c..38f6f74ff4fd 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -7,6 +7,7 @@ lib.makeScope newScope (self: {
   # Components
   csdp = self.callPackage ./csdp { };
   cvc5 = self.callPackage ./cvc5 { };
+  e = self.callPackage ./e { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
   polyml = self.callPackage ./polyml { };
diff --git a/pkgs/by-name/is/isabelleComponents/e/default.nix b/pkgs/by-name/is/isabelleComponents/e/default.nix
new file mode 100644
index 000000000000..2d6a20d3a118
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/e/default.nix
@@ -0,0 +1,6 @@
+{ eprover-ho, addSettings }:
+
+addSettings eprover-ho (finalAttrs: ''
+  E_HOME=${finalAttrs.finalPackage}/bin
+  E_VERSION=${finalAttrs.version}
+'')
