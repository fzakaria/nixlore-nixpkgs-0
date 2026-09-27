From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/62] isabelle: use nix built gnu utils
Date: Sun, 27 Sep 2026 12:05:29 +0000
Message-ID: <567461.patch.85791beea1ae@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/85791beea1aea6fb63a3fee4db62cdaa4c5daa35
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix              |  3 ++-
 pkgs/by-name/is/isabelleComponents/components.nix |  1 +
 .../is/isabelleComponents/gnu-utils/default.nix   | 15 +++++++++++++++
 3 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/gnu-utils/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index e42894d68ee7..9147210ba00a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -121,6 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/find_facts_web-${isabelleComponents.find_facts_web.version}' '${isabelleComponents.find_facts_web.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/foiltex-${isabelleComponents.foiltex.version}' '${isabelleComponents.foiltex.settings}' \
+      --replace-fail 'contrib/gnu-utils-20211030' '${isabelleComponents.gnu-utils}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
@@ -141,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
-           contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b
+           contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 568b623f92db..c145d3bd2432 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -16,6 +16,7 @@ lib.makeScope newScope (self: {
   find_facts_web = self.callPackage ./find_facts_web { };
   flatlaf = self.callPackage ./flatlaf { };
   foiltex = self.callPackage ./foiltex { };
+  gnu-utils = self.callPackage ./gnu-utils { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
   kodkodi = self.callPackage ./kodkodi { };
diff --git a/pkgs/by-name/is/isabelleComponents/gnu-utils/default.nix b/pkgs/by-name/is/isabelleComponents/gnu-utils/default.nix
new file mode 100644
index 000000000000..5e9487dd8a1a
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/gnu-utils/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  writeTextFile,
+  coreutils,
+  gnutar,
+}:
+
+writeTextFile {
+  name = "gnu-utils-settings";
+  text = ''
+    ISABELLE_PRINTENV="${lib.getExe' coreutils "printenv"}"
+    ISABELLE_TAR="${lib.getExe gnutar}"
+  '';
+  destination = "/etc/settings";
+}
