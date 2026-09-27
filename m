From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/62] isabelleComponents.mlton: init at 20241230
Date: Sun, 27 Sep 2026 12:05:41 +0000
Message-ID: <567461.patch.24bc88623894@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/24bc88623894ddc0d9f1ff444f49e4510926bd9f
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                 |  4 +++-
 pkgs/by-name/is/isabelleComponents/components.nix    |  1 +
 pkgs/by-name/is/isabelleComponents/mlton/default.nix | 12 ++++++++++++
 3 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/mlton/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 59188228960a..9382cdb0de95 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.llncs
     isabelleComponents.opam
     isabelleComponents.minisat
+    isabelleComponents.mlton
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -147,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/llncs-2.25' '${isabelleComponents.llncs.settings}' \
       --replace-fail 'contrib/opam-2.0.7' '${isabelleComponents.opam.settings}' \
       --replace-fail 'contrib/minisat-2.2.1-2' '${isabelleComponents.minisat.settings}' \
+      --replace-fail 'contrib/mlton-20241230-1' '${isabelleComponents.mlton.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -168,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
-           contrib/minisat-2.2.1-1
+           contrib/minisat-2.2.1-1 contrib/mlton-20241230-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 1853c93c36a2..bcbf3adb8e5a 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -30,6 +30,7 @@ lib.makeScope newScope (self: {
   lipics = self.callPackage ./lipics { };
   llncs = self.callPackage ./llncs { };
   minisat = self.callPackage ./minisat { };
+  mlton = self.callPackage ./mlton { };
   nunchaku = self.callPackage ./nunchaku { };
   opam = self.callPackage ./opam { };
   polyml = self.callPackage ./polyml { };
diff --git a/pkgs/by-name/is/isabelleComponents/mlton/default.nix b/pkgs/by-name/is/isabelleComponents/mlton/default.nix
new file mode 100644
index 000000000000..f6943fc5a6a3
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/mlton/default.nix
@@ -0,0 +1,12 @@
+{
+  mlton20241230,
+  addSettings,
+  lib,
+  stdenv,
+}:
+
+addSettings mlton20241230 (finalAttrs: ''
+  MINISAT_HOME=${finalAttrs.finalPackage}
+  ISABELLE_MLTON=${lib.getExe' finalAttrs.finalPackage "mlton"}
+  ISABELLE_MLTON_OPTIONS="${lib.optionalString stdenv.hostPlatform.isLinux "-pi-style npi"}"
+'')
