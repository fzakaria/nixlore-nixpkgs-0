From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/62] isabelleComponents.postgresql_jdbc: init at 42.7.8
Date: Sun, 27 Sep 2026 12:05:44 +0000
Message-ID: <567461.patch.94b13ab0c835@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/94b13ab0c8356eb4ede620b6833c541f5dcc82ca
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                         | 4 +++-
 pkgs/by-name/is/isabelleComponents/components.nix            | 1 +
 .../is/isabelleComponents/postgresql_jdbc/default.nix        | 5 +++++
 3 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/postgresql_jdbc/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 9748647dd8bb..5f42ae441704 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.mlton
     isabelleComponents.pdfjs
     isabelleComponents.prismjs
+    isabelleComponents.postgresql_jdbc
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -155,6 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/prismjs-1.30.0' '${isabelleComponents.prismjs.settings}' \
+      --replace-fail 'contrib/postgresql-42.7.8' '${isabelleComponents.postgresql_jdbc.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
@@ -175,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
-           contrib/prismjs-1.30.0
+           contrib/prismjs-1.30.0 contrib/postgresql-42.7.8
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index b2143e30618b..11c4e9420c50 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -35,6 +35,7 @@ lib.makeScope newScope (self: {
   opam = self.callPackage ./opam { };
   pdfjs = self.callPackage ./pdfjs { };
   polyml = self.callPackage ./polyml { };
+  postgresql_jdbc = self.callPackage ./postgresql_jdbc { };
   prismjs = self.callPackage ./prismjs { };
   scala = self.callPackage ./scala { };
   setup = self.callPackage ./setup { };
diff --git a/pkgs/by-name/is/isabelleComponents/postgresql_jdbc/default.nix b/pkgs/by-name/is/isabelleComponents/postgresql_jdbc/default.nix
new file mode 100644
index 000000000000..cbd49b4aef10
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/postgresql_jdbc/default.nix
@@ -0,0 +1,5 @@
+{ pkgs, addSettings }:
+
+addSettings pkgs.postgresql_jdbc (finalAttrs: ''
+  classpath "${finalAttrs.finalPackage}/share/java/postgresql-jdbc.jar"
+'')
