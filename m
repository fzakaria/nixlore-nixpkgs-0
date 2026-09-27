From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/62] isabelleComponents.minisat: init at 2.2.1
Date: Sun, 27 Sep 2026 12:05:40 +0000
Message-ID: <567461.patch.5c9bbc3fe99e@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/5c9bbc3fe99ef2ff2b1268eb9bf194eed630860d
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                   |  5 ++++-
 pkgs/by-name/is/isabelleComponents/components.nix      |  1 +
 pkgs/by-name/is/isabelleComponents/minisat/default.nix | 10 ++++++++++
 3 files changed, 15 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/minisat/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 7bf1e1aa1710..59188228960a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.lipics
     isabelleComponents.llncs
     isabelleComponents.opam
+    isabelleComponents.minisat
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -145,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/lipics-3.1.3-1' '${isabelleComponents.lipics.settings}' \
       --replace-fail 'contrib/llncs-2.25' '${isabelleComponents.llncs.settings}' \
       --replace-fail 'contrib/opam-2.0.7' '${isabelleComponents.opam.settings}' \
+      --replace-fail 'contrib/minisat-2.2.1-2' '${isabelleComponents.minisat.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -165,7 +167,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
-           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7
+           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
+           contrib/minisat-2.2.1-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index d5d477ff4d86..1853c93c36a2 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -29,6 +29,7 @@ lib.makeScope newScope (self: {
   kodkodi = self.callPackage ./kodkodi { };
   lipics = self.callPackage ./lipics { };
   llncs = self.callPackage ./llncs { };
+  minisat = self.callPackage ./minisat { };
   nunchaku = self.callPackage ./nunchaku { };
   opam = self.callPackage ./opam { };
   polyml = self.callPackage ./polyml { };
diff --git a/pkgs/by-name/is/isabelleComponents/minisat/default.nix b/pkgs/by-name/is/isabelleComponents/minisat/default.nix
new file mode 100644
index 000000000000..e31bd33cf42e
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/minisat/default.nix
@@ -0,0 +1,10 @@
+{
+  pkgs,
+  addSettings,
+  lib,
+}:
+
+addSettings pkgs.minisat (finalAttrs: ''
+  MINISAT_HOME=${finalAttrs.finalPackage}
+  ISABELLE_MINISAT=${lib.getExe' finalAttrs.finalPackage "minisat"}
+'')
