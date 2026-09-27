From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/62] isabelleComponents.stack: init at 3.9.3
Date: Sun, 27 Sep 2026 12:05:49 +0000
Message-ID: <567461.patch.d1eab67690cd@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/d1eab67690cd4536132fe9f954f223a62ec01e62
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix                 | 4 +++-
 pkgs/by-name/is/isabelleComponents/components.nix    | 1 +
 pkgs/by-name/is/isabelleComponents/stack/default.nix | 9 +++++++++
 3 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/stack/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index bd80ac437265..a829ba5e6802 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.smbc
     isabelleComponents.solr
     isabelleComponents.sqlite
+    isabelleComponents.stack
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -167,6 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/solr-${isabelleComponents.solr.version}' '${isabelleComponents.solr.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/sqlite-${isabelleComponents.sqlite.version}' '${isabelleComponents.sqlite.settings}' \
+      --replace-fail 'contrib/stack-2.15.7' '${isabelleComponents.stack.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
       --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
@@ -186,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
            contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
-           contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0
+           contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0 contrib/stack-2.15.7
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index f7e3d9d7779f..b0ede7077b47 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -45,6 +45,7 @@ lib.makeScope newScope (self: {
   solr = self.callPackage ./solr { };
   spass = self.callPackage ./spass { };
   sqlite = self.callPackage ./sqlite { };
+  stack = self.callPackage ./stack { };
   vampire = self.callPackage ./vampire { };
   verit = self.callPackage ./verit { };
   vscode_extension = self.callPackage ./vscode_extension { };
diff --git a/pkgs/by-name/is/isabelleComponents/stack/default.nix b/pkgs/by-name/is/isabelleComponents/stack/default.nix
new file mode 100644
index 000000000000..63e5d0d1e2ed
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/stack/default.nix
@@ -0,0 +1,9 @@
+{
+  pkgs,
+  lib,
+  addSettings,
+}:
+
+addSettings pkgs.stack (finalAttrs: ''
+  ISABELLE_STACK="${lib.getExe finalAttrs.finalPackage}"
+'')
