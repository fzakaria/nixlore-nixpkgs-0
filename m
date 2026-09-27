From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/62] isabelleComponents.opam: init at 2.5.2
Date: Sun, 27 Sep 2026 12:05:39 +0000
Message-ID: <567461.patch.024b232e908c@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/024b232e908c5dba7b8f3aab2506a64732d18cc0
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                | 4 +++-
 pkgs/by-name/is/isabelleComponents/components.nix   | 1 +
 pkgs/by-name/is/isabelleComponents/opam/default.nix | 9 +++++++++
 3 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/opam/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 7ebeeee500f6..7bf1e1aa1710 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -85,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.jsvg
     isabelleComponents.lipics
     isabelleComponents.llncs
+    isabelleComponents.opam
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -143,6 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/lipics-3.1.3-1' '${isabelleComponents.lipics.settings}' \
       --replace-fail 'contrib/llncs-2.25' '${isabelleComponents.llncs.settings}' \
+      --replace-fail 'contrib/opam-2.0.7' '${isabelleComponents.opam.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -163,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
-           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25
+           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 3f1ec71e9275..d5d477ff4d86 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -30,6 +30,7 @@ lib.makeScope newScope (self: {
   lipics = self.callPackage ./lipics { };
   llncs = self.callPackage ./llncs { };
   nunchaku = self.callPackage ./nunchaku { };
+  opam = self.callPackage ./opam { };
   polyml = self.callPackage ./polyml { };
   scala = self.callPackage ./scala { };
   setup = self.callPackage ./setup { };
diff --git a/pkgs/by-name/is/isabelleComponents/opam/default.nix b/pkgs/by-name/is/isabelleComponents/opam/default.nix
new file mode 100644
index 000000000000..97fc28bfedf9
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/opam/default.nix
@@ -0,0 +1,9 @@
+{
+  addSettings,
+  pkgs,
+  lib,
+}:
+
+addSettings pkgs.opam (finalAttrs: ''
+  ISABELLE_OPAM="${lib.getExe' finalAttrs.finalPackage "opam"}"
+'')
