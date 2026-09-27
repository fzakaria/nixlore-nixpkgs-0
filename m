From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/62] isabelleComponents.rsync: init at 3.5.0
Date: Sun, 27 Sep 2026 12:05:45 +0000
Message-ID: <567461.patch.aa2f38dec513@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/aa2f38dec513bcb2197afed0a52aa4a45b352383
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix           |  4 +++-
 .../is/isabelleComponents/components.nix       |  1 +
 .../is/isabelleComponents/rsync/default.nix    | 18 ++++++++++++++++++
 3 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/rsync/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 5f42ae441704..a2ce849a9822 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.pdfjs
     isabelleComponents.prismjs
     isabelleComponents.postgresql_jdbc
+    isabelleComponents.rsync
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -157,6 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/prismjs-1.30.0' '${isabelleComponents.prismjs.settings}' \
       --replace-fail 'contrib/postgresql-42.7.8' '${isabelleComponents.postgresql_jdbc.settings}' \
+      --replace-fail 'contrib/rsync-3.2.7-1' '${isabelleComponents.rsync.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
@@ -177,7 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
-           contrib/prismjs-1.30.0 contrib/postgresql-42.7.8
+           contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 11c4e9420c50..65ce530ca42d 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -37,6 +37,7 @@ lib.makeScope newScope (self: {
   polyml = self.callPackage ./polyml { };
   postgresql_jdbc = self.callPackage ./postgresql_jdbc { };
   prismjs = self.callPackage ./prismjs { };
+  rsync = self.callPackage ./rsync { };
   scala = self.callPackage ./scala { };
   setup = self.callPackage ./setup { };
   sha1 = self.callPackage ./sha1 { };
diff --git a/pkgs/by-name/is/isabelleComponents/rsync/default.nix b/pkgs/by-name/is/isabelleComponents/rsync/default.nix
new file mode 100644
index 000000000000..2accb9f1d9bf
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/rsync/default.nix
@@ -0,0 +1,18 @@
+{
+  pkgs,
+  lib,
+  addSettings,
+}:
+
+addSettings
+  (pkgs.rsync.override {
+    enableACLs = false;
+    enableLZ4 = false;
+    enableOpenSSL = false;
+    enableXXHash = false;
+    enableZstd = false;
+  })
+  (finalAttrs: ''
+    ISABELLE_RSYNC_HOME=${finalAttrs.finalPackage}
+    ISABELLE_RSYNC=${lib.getExe finalAttrs.finalPackage}
+  '')
