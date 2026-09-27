From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/62] isabelleComponents.sha1: init at 2024
Date: Sun, 27 Sep 2026 12:05:06 +0000
Message-ID: <567461.patch.b4ef88f9a6f4@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/b4ef88f9a6f4ec3149fbd188b65bb25fc88df611
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha1 is a unique one, it isn't included in isabelle as a component, so
we won't provide a settings file (so if it's tried to be included as a
component, it'll throw an evaluation error)
---
 pkgs/by-name/is/isabelle/package.nix          | 27 +------------
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/sha1/default.nix    | 39 +++++++++++++++++++
 3 files changed, 41 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/sha1/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 85d8d3be0030..fc61ecd767f0 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -22,7 +22,6 @@
   desktopToDarwinBundle,
   isabelleComponents,
   symlinkJoin,
-  fetchhg,
   electron,
   writableTmpDirAsHomeHook,
 }:
@@ -38,29 +37,6 @@ let
 
   platform = platforms."${stdenv.hostPlatform.system}";
 
-  sha1 = stdenv.mkDerivation {
-    pname = "isabelle-sha1";
-    version = "2024";
-
-    src = fetchhg {
-      url = "https://isabelle.sketis.net/repos/sha1";
-      rev = "0ce12663fe76";
-      hash = "sha256-DB/ETVZhbT82IMZA97TmHG6gJcGpFavxDKDTwPzIF80=";
-    };
-
-    buildPhase = ''
-      CFLAGS="-fPIC -I."
-      LDFLAGS="-fPIC -shared"
-      $CC $CFLAGS -c sha1.c -o sha1.o
-      $CC $LDFLAGS sha1.o -o libsha1.so
-    '';
-
-    installPhase = ''
-      mkdir -p $out/lib
-      cp libsha1.so $out/lib/
-    '';
-  };
-
   cvc5' =
     (cvc5.override {
       libpoly = libpoly.overrideAttrs {
@@ -198,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'cmd.add("bash");' "cmd.add(\"$SHELL\");"
 
     substituteInPlace src/Pure/General/sha1.ML \
-      --replace-fail '"$ML_HOME/" ^ (if ML_System.platform_is_windows then "sha1.dll" else "libsha1.so")' '"${sha1}/lib/libsha1.so"'
+      --replace-fail '"$ML_HOME/" ^ (if ML_System.platform_is_windows then "sha1.dll" else "libsha1.so")' '"${isabelleComponents.sha1}/lib/libsha1.so"'
 
     rm -r heaps
   ''
@@ -293,7 +269,6 @@ stdenv.mkDerivation (finalAttrs: {
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
     cvc5 = cvc5';
-    sha1 = sha1;
     withComponents =
       f:
       let
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 544dd5e302f8..33d561e4acee 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -3,5 +3,6 @@
 lib.makeScope newScope (self: {
   isabelle-linter = self.callPackage ./isabelle-linter { };
   polyml = self.callPackage ./polyml { };
+  sha1 = self.callPackage ./sha1 { };
   vampire = self.callPackage ./vampire { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/sha1/default.nix b/pkgs/by-name/is/isabelleComponents/sha1/default.nix
new file mode 100644
index 000000000000..cf28aa33e9a0
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/sha1/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+}:
+
+stdenv.mkDerivation {
+  pname = "isabelle-sha1";
+  version = "2024";
+
+  src = fetchhg {
+    url = "https://isabelle.sketis.net/repos/sha1";
+    rev = "0ce12663fe76";
+    hash = "sha256-DB/ETVZhbT82IMZA97TmHG6gJcGpFavxDKDTwPzIF80=";
+  };
+
+  buildPhase = ''
+    CFLAGS="-fPIC -I."
+    LDFLAGS="-fPIC -shared"
+    $CC $CFLAGS -c sha1.c -o sha1.o
+    $CC $LDFLAGS sha1.o -o libsha1.so
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp libsha1.so $out/lib/
+  '';
+
+  meta = {
+    description = "Linter component for Isabelle";
+    homepage = "https://github.com/isabelle-prover/isabelle-linter";
+    maintainers = with lib.maintainers; [
+      jvanbruegge
+      sempiternal-aurora
+    ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
