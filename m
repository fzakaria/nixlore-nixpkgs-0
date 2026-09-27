From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/62] isabelleComponents.z3: init at 4.4.0pre-4
Date: Sun, 27 Sep 2026 12:05:14 +0000
Message-ID: <567461.patch.425816e0c6d0@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/425816e0c6d06dc87be5a9979deb6680584a56a5
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          | 18 ++++--
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/z3/default.nix      | 58 +++++++++++++++++++
 3 files changed, 71 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/z3/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index f4c0f30807df..f410dc266e12 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -25,6 +25,8 @@ let
   };
 
   platform = platforms."${stdenv.hostPlatform.system}";
+
+  z3Available = lib.meta.availableOn stdenv.hostPlatform isabelleComponents.z3;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
@@ -66,6 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
     net-tools
     isabelleComponents.cvc5
     isabelleComponents.csdp
+  ]
+  ++ lib.optionals z3Available [
+    isabelleComponents.z3
   ];
 
   patches = [
@@ -80,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The z3 version isabelle uses is only built for x86_64
   # even though it can work on apple-silicon with rosetta, leave this up to the user
-  doCheck = stdenv.hostPlatform.isx86_64;
+  doCheck = z3Available;
   checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
 
   postUnpack = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -109,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -rf contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 contrib/e-3.2 contrib/jdk-21.0.9 \
            contrib/polyml-5.9.2-2 contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 \
-           contrib/vscodium-*
+           contrib/vscodium-* contrib/z3-4.4.0pre-4
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
@@ -123,8 +128,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     rm -r heaps
   ''
+  + lib.optionalString z3Available ''
+    substituteInPlace etc/components \
+      --replace-fail 'contrib/z3-${isabelleComponents.z3.version}' '${isabelleComponents.z3.settings}'
+  ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for f in contrib/*/${platform}/{z3,nunchaku,SPASS,zipperposition}; do
+    for f in contrib/*/${platform}/{nunchaku,SPASS,zipperposition}; do
       patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f"${lib.optionalString stdenv.hostPlatform.isAarch64 " || true"}
     done
     patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/${platform}/bash_process
@@ -137,9 +146,6 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }" $d/*.so
     done
-  ''
-  + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
-    patchelf --set-rpath "${lib.getLib stdenv.cc.cc}/lib" contrib/z3-*/${platform}/z3
   '';
 
   buildPhase = ''
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 819a8718847c..712ba22cd042 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -16,4 +16,5 @@ lib.makeScope newScope (self: {
   verit = self.callPackage ./verit { };
   vscode_extension = self.callPackage ./vscode_extension { };
   vscodium = self.callPackage ./vscodium { };
+  z3 = self.callPackage ./z3 { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/z3/default.nix b/pkgs/by-name/is/isabelleComponents/z3/default.nix
new file mode 100644
index 000000000000..ffca779cd9e3
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/z3/default.nix
@@ -0,0 +1,58 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  autoPatchelfHook,
+  writeTextFile,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "z3";
+  version = "4.4.0pre-4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/z3-${finalAttrs.version}.tar.gz";
+    hash = "sha256-s3qNWegj3KvVrkOCFSKmpyDRDLDRKROch21zC/KohR0=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${stdenv.hostPlatform.system}/z3 $out/bin
+  '';
+
+  passthru.settings =
+    let
+      Z3_INSTALLED = stdenv.hostPlatform.system == "x86_64-linux";
+    in
+    writeTextFile {
+      name = "z3-settings";
+      text = ''
+        Z3_INSTALLED=${lib.boolToYesNo Z3_INSTALLED}
+      ''
+      + lib.optionalString Z3_INSTALLED ''
+        Z3_HOME=${finalAttrs.finalPackage}
+        Z3_SOLVER=${finalAttrs.finalPackage}/bin/z3
+        Z3_VERSION=${finalAttrs.version}
+      '';
+      destination = "/etc/settings";
+    };
+
+  meta = {
+    description = "High-performance theorem prover and SMT solver";
+    mainProgram = "z3";
+    homepage = "https://github.com/Z3Prover/z3";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
