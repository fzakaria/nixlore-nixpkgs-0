From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/62] isabelleComponents.csdp: init at 6.1.1
Date: Sun, 27 Sep 2026 12:05:10 +0000
Message-ID: <567461.patch.ff4534def92d@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/ff4534def92d84f0d4d092a480cca7e9bd48a44e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix               | 14 +++++---------
 pkgs/by-name/is/isabelleComponents/components.nix  |  1 +
 .../by-name/is/isabelleComponents/csdp/default.nix |  9 +++++++++
 3 files changed, 15 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/csdp/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index c09067a4fa15..96ce874338b0 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -7,7 +7,6 @@
   net-tools,
   scala_3,
   eprover-ho,
-  csdp,
   rlwrap,
   perl,
   procps,
@@ -68,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     eprover-ho
     net-tools
     isabelleComponents.cvc5
-    csdp
+    isabelleComponents.csdp
   ];
 
   patches = [
@@ -102,26 +101,23 @@ stdenv.mkDerivation (finalAttrs: {
       E_VERSION=${eprover-ho.version}
     EOF
 
-    cat >contrib/csdp-*/etc/settings <<EOF
-      ISABELLE_CSDP=${csdp}/bin/csdp
-    EOF
-
     echo ISABELLE_LINE_EDITOR=${rlwrap}/bin/rlwrap >>etc/settings
 
-    for comp in contrib/e-* contrib/csdp-*; do
+    for comp in contrib/e-*; do
       rm -rf $comp/${if stdenv.hostPlatform.isx86 then "x86" else "arm"}*
     done
     rm -rf contrib/*/src
 
     substituteInPlace etc/components \
+      --replace-fail 'contrib/csdp-6.1.1-1' '${isabelleComponents.csdp.settings}' \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}'
 
-    rm -rf contrib/cvc5-1.2.0-1 contrib/jdk-21.0.9 contrib/polyml-5.9.2-2 \
-           contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3
+    rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/jdk-21.0.9 \
+           contrib/polyml-5.9.2-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 24fd347a8d0a..bbabced9411c 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -5,6 +5,7 @@ lib.makeScope newScope (self: {
   addSettings = self.callPackage ./add-settings.nix { };
 
   # Components
+  csdp = self.callPackage ./csdp { };
   cvc5 = self.callPackage ./cvc5 { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
diff --git a/pkgs/by-name/is/isabelleComponents/csdp/default.nix b/pkgs/by-name/is/isabelleComponents/csdp/default.nix
new file mode 100644
index 000000000000..1d64d85571be
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/csdp/default.nix
@@ -0,0 +1,9 @@
+{
+  addSettings,
+  pkgs,
+  lib,
+}:
+
+addSettings pkgs.csdp (finalAttrs: ''
+  ISABELLE_CSDP="${lib.getExe' finalAttrs.finalPackage "csdp"}"
+'')
