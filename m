From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/62] isabelleComponents.smbc: init at 0.6.1-unstable-2022-06-23
Date: Sun, 27 Sep 2026 12:05:46 +0000
Message-ID: <567461.patch.8698915b3107@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/8698915b310710d05c4416c0871754bb0d9b5e22
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                | 5 ++++-
 pkgs/by-name/is/isabelleComponents/components.nix   | 1 +
 pkgs/by-name/is/isabelleComponents/smbc/default.nix | 6 ++++++
 3 files changed, 11 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/smbc/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index a2ce849a9822..7626b3729606 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.prismjs
     isabelleComponents.postgresql_jdbc
     isabelleComponents.rsync
+    isabelleComponents.smbc
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -160,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/postgresql-42.7.8' '${isabelleComponents.postgresql_jdbc.settings}' \
       --replace-fail 'contrib/rsync-3.2.7-1' '${isabelleComponents.rsync.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
+      --replace-fail 'contrib/smbc-0.4.1' '${isabelleComponents.smbc.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
@@ -179,7 +181,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
-           contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1
+           contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
+           contrib/smbc-0.4.1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 65ce530ca42d..1d7b51e652c3 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -41,6 +41,7 @@ lib.makeScope newScope (self: {
   scala = self.callPackage ./scala { };
   setup = self.callPackage ./setup { };
   sha1 = self.callPackage ./sha1 { };
+  smbc = self.callPackage ./smbc { };
   spass = self.callPackage ./spass { };
   vampire = self.callPackage ./vampire { };
   verit = self.callPackage ./verit { };
diff --git a/pkgs/by-name/is/isabelleComponents/smbc/default.nix b/pkgs/by-name/is/isabelleComponents/smbc/default.nix
new file mode 100644
index 000000000000..5bbb569429cf
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/smbc/default.nix
@@ -0,0 +1,6 @@
+{ ocamlPackages, addSettings }:
+
+addSettings ocamlPackages.smbc (finalAttrs: ''
+  SMBC_HOME="${finalAttrs.finalPackage}/bin"
+  SMBC_VERSION="${finalAttrs.version}";
+'')
