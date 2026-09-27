From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/62] isabelleComponents.solr: init at 9.9.0
Date: Sun, 27 Sep 2026 12:05:47 +0000
Message-ID: <567461.patch.e988e7e25668@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/e988e7e2566827b6927862d20cc450184106c368
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 ++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/solr/default.nix    | 28 +++++++++++++++++++
 3 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/solr/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 7626b3729606..459157c84b8a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.postgresql_jdbc
     isabelleComponents.rsync
     isabelleComponents.smbc
+    isabelleComponents.solr
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -162,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/rsync-3.2.7-1' '${isabelleComponents.rsync.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
       --replace-fail 'contrib/smbc-0.4.1' '${isabelleComponents.smbc.settings}' \
+      --replace-fail 'contrib/solr-${isabelleComponents.solr.version}' '${isabelleComponents.solr.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
@@ -182,7 +184,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
            contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
-           contrib/smbc-0.4.1
+           contrib/smbc-0.4.1 contrib/solr-9.9.0
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 1d7b51e652c3..2b54adea56d8 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -42,6 +42,7 @@ lib.makeScope newScope (self: {
   setup = self.callPackage ./setup { };
   sha1 = self.callPackage ./sha1 { };
   smbc = self.callPackage ./smbc { };
+  solr = self.callPackage ./solr { };
   spass = self.callPackage ./spass { };
   vampire = self.callPackage ./vampire { };
   verit = self.callPackage ./verit { };
diff --git a/pkgs/by-name/is/isabelleComponents/solr/default.nix b/pkgs/by-name/is/isabelleComponents/solr/default.nix
new file mode 100644
index 000000000000..15a015e418e1
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/solr/default.nix
@@ -0,0 +1,28 @@
+{ stdenvNoCC, fetchurl }:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "solr";
+  version = "9.9.0";
+
+  outputs = [
+    "out"
+    "settings"
+  ];
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/solr-${finalAttrs.version}.tar.gz";
+    hash = "sha256-/njaMplSwjuEr7LOsHsMeM8np7EMoS2BKRJp6qg0QQg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp lib/*.jar $out/lib
+
+    mkdir -p $settings/etc
+    substitute etc/settings $settings/etc/settings \
+      --replace-fail '$COMPONENT' "$out"
+
+    runHook postInstall
+  '';
+})
