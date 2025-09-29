From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octave.withPackages: fix null reference on darwin
Date: Mon, 29 Sep 2025 09:16:36 +0000
Message-ID: <447122.patch.253a64827a4f@nixpkgs.nixlore.dev>
In-Reply-To: <447122@nixpkgs.nixlore.dev>
References: <447122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447122/commits/253a64827a4f25a1760b017563c816b80cb852d5
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/build-env.nix | 11 ++++++++---
 pkgs/development/interpreters/octave/default.nix   |  7 +++++++
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
index d83003aa8a8a..373567d92cc5 100644
--- a/pkgs/development/interpreters/octave/build-env.nix
+++ b/pkgs/development/interpreters/octave/build-env.nix
@@ -19,6 +19,11 @@
 let
   packages = computeRequiredOctavePackages extraLibs;
 
+  # glibcLocalesUtf8 is null on darwin
+  localeArchiveArgs = lib.optionalString (glibcLocalesUtf8 != null) ''
+    --set LOCALE_ARCHIVE "${glibcLocalesUtf8}/lib/locale/locale-archive"
+  '';
+
 in
 buildEnv {
   name = "${octave.name}-env";
@@ -47,7 +52,7 @@ buildEnv {
            if [ -x $prg ]; then
               makeWrapper "${octave}/bin/$prg" "$out/bin/$prg" \
                           --set OCTAVE_SITE_INITFILE "$out/share/octave/site/m/startup/octaverc" \
-                          --set LOCALE_ARCHIVE "${glibcLocalesUtf8}/lib/locale/locale-archive"
+                          ${localeArchiveArgs}
            fi
        done
        cd $out
@@ -87,9 +92,9 @@ buildEnv {
   ''
   + postBuild;
 
-  inherit (octave) meta;
+  inherit (octave) meta version;
 
-  passthru = octave.passthru // {
+  passthru = (removeAttrs octave.passthru [ "tests" ]) // {
     interpreter = "$out/bin/octave";
     inherit octave;
     env = stdenv.mkDerivation {
diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index 9eacfd0b8566..68d7a853467f 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -7,6 +7,7 @@
   ncurses,
   perl,
   flex,
+  testers,
   texinfo,
   qhull,
   libsndfile,
@@ -226,6 +227,12 @@ stdenv.mkDerivation (finalAttrs: {
     withPackages = import ./with-packages.nix { inherit buildEnv octavePackages; };
     pkgs = octavePackages;
     interpreter = "${finalAttrs.finalPackage}/bin/octave";
+    tests = {
+      wrapper = testers.testVersion {
+        package = finalAttrs.finalPackage.withPackages (ps: [ ps.doctest ]);
+        command = "octave --version";
+      };
+    };
   };
 
   meta = {
