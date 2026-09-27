From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/62] isabelleComponents.elm: init at 0.19.2
Date: Sun, 27 Sep 2026 12:05:25 +0000
Message-ID: <567461.patch.e22700caa75c@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/e22700caa75c494875f9292faf8dad31712a7da8
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix               | 4 +++-
 pkgs/by-name/is/isabelleComponents/components.nix  | 1 +
 pkgs/by-name/is/isabelleComponents/elm/default.nix | 5 +++++
 3 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/elm/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index eb83df0688fc..11ca83e37b85 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.scala
     isabelleComponents.kodkodi
     isabelleComponents.bib2xhtml
+    isabelleComponents.elm
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -112,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
       --replace-fail 'contrib/easychair-3.5' '${isabelleComponents.easychair.settings}' \
+      --replace-fail 'contrib/elm-0.19.1' '${isabelleComponents.elm.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
@@ -132,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
-           contrib/easychair-3.5
+           contrib/easychair-3.5 contrib/elm-0.19.1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 4c0bf30bf26e..56248b17b27c 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -11,6 +11,7 @@ lib.makeScope newScope (self: {
   cvc5 = self.callPackage ./cvc5 { };
   e = self.callPackage ./e { };
   easychair = self.callPackage ./easychair { };
+  elm = self.callPackage ./elm { };
   flatlaf = self.callPackage ./flatlaf { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
diff --git a/pkgs/by-name/is/isabelleComponents/elm/default.nix b/pkgs/by-name/is/isabelleComponents/elm/default.nix
new file mode 100644
index 000000000000..b7ab0e22cd06
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/elm/default.nix
@@ -0,0 +1,5 @@
+{ elmPackages, addSettings }:
+
+addSettings elmPackages.elm (finalAttrs: ''
+  ISABELLE_ELM_HOME="${finalAttrs.finalPackage}/bin"
+'')
