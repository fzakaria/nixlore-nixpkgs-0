From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: 3.22.6 -> 4.0.2
Date: Tue, 08 Dec 2026 13:16:11 +0000
Message-ID: <599240.patch.fbfa02932d6a@nixpkgs.nixlore.dev>
In-Reply-To: <599240@nixpkgs.nixlore.dev>
References: <599240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599240/commits/fbfa02932d6ae86e2c9f528e75adc81ec767e4f2
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unityhub/package.nix | 38 +++++++++++++++-------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 68cd59bfd646..868937ac2b3f 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unityhub";
-  version = "3.22.6";
+  version = "4.0.2";
 
   src = fetchurl {
     url = "https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/pool/main/u/unity/unityhub_amd64/UnityHubSetup-${finalAttrs.version}-amd64.deb";
-    hash = "sha256-8Ws0QcalBiJF7vSQQVECtl0gNMSRZY8LVLlsu6CB92g=";
+    hash = "sha256-znhNgMzlEXs4fJYxDTMiMnpU1eb8TbocGHTxedNBCCw=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) version;
     runScript = "";
 
+    # Hub registers /proc/self/exe as the unityhub:// handler; make that the wrapper
+    extraBwrapArgs = [
+      ''''${UNITYHUB_FHS_REAL_EXE:+--ro-bind "$UNITYHUB_FHS_REAL_EXE" "$UNITYHUB_FHS_WRAPPER_EXE"}''
+    ];
+
     targetPkgs =
       pkgs:
       with pkgs;
@@ -125,23 +130,22 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    mv usr/lib/ $out/opt/
+    mkdir -p $out/opt $out/bin
+    mv usr/lib/unityhub $out/opt/
     mv usr/share/ $out
 
-    # `/opt/unityhub/unityhub` is a shell wrapper that runs `/opt/unityhub/unityhub-bin`
-    # which we don't need and overwrite with our own wrapper that uses the fhs env.
-    makeWrapper ${finalAttrs.fhsEnv}/bin/unityhub-fhs-env $out/opt/unityhub/unityhub \
-      --add-flags $out/opt/unityhub/unityhub-bin \
-      --argv0 unityhub
-
-    mkdir -p $out/bin
-    ln -s $out/opt/unityhub/unityhub $out/bin/unityhub
-
-    # This file is used by auto updater to determine whether this install is
-    # a .deb, .rpm, etc. Remove this to disable the auto updater, which auto
-    # downloads the update, in addition to being useless.
-    rm $out/opt/unityhub/resources/package-type
+    # Unity Hub 4 is a native (GPUI) binary rather than an Electron app.
+    # Move the real binaries aside and replace them with wrappers that run
+    # them inside the FHS env (the editors it launches need it too).
+    for bin in unityhub unity; do
+      mv $out/opt/unityhub/$bin $out/opt/unityhub/.$bin-unwrapped
+      makeWrapper ${finalAttrs.fhsEnv}/bin/unityhub-fhs-env $out/opt/unityhub/$bin \
+        --set UNITYHUB_FHS_REAL_EXE $out/opt/unityhub/.$bin-unwrapped \
+        --set UNITYHUB_FHS_WRAPPER_EXE $out/opt/unityhub/$bin \
+        --add-flags $out/opt/unityhub/$bin \
+        --argv0 $bin
+      ln -s $out/opt/unityhub/$bin $out/bin/$bin
+    done
 
     runHook postInstall
   '';
