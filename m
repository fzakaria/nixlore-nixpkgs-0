From: "Josh" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Thu, 30 Jul 2026 19:54:47 +0000
Message-ID: <547514.patch.eb3eb914e245@nixpkgs.nixlore.dev>
In-Reply-To: <547514@nixpkgs.nixlore.dev>
References: <547514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547514/commits/eb3eb914e245a18f3ae04af2efc95f1d526ce933
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/suwayomi-server.nix     |  9 +++++++
 pkgs/by-name/su/suwayomi-server/package.nix   | 25 +++++++++++++------
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
index 0041ee9f7860..5556190ad42c 100644
--- a/nixos/modules/services/web-apps/suwayomi-server.nix
+++ b/nixos/modules/services/web-apps/suwayomi-server.nix
@@ -216,6 +216,15 @@ in
         wants = [ "network-online.target" ];
         after = [ "network-online.target" ];
 
+        environment.JAVA_TOOL_OPTIONS = "-Djava.io.tmpdir=${cfg.dataDir}/tmp";
+
+        preStart = lib.optionalString (cfg.package ? kcefRuntime) ''
+          kcefBinDir="${cfg.dataDir}/.local/share/Tachidesk/bin"
+          rm -rf "$kcefBinDir/kcef"
+          mkdir -p "$kcefBinDir" "${cfg.dataDir}/tmp/Tachidesk/webUI-serve"
+          ln -s ${cfg.package.kcefRuntime} "$kcefBinDir/kcef"
+        '';
+
         script = ''
           ${lib.optionalString cfg.settings.server.basicAuthEnabled ''
             export TACHIDESK_SERVER_BASIC_AUTH_PASSWORD="$(<${cfg.settings.server.basicAuthPasswordFile})"
diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
index 777933a88149..99fb99ac123e 100644
--- a/pkgs/by-name/su/suwayomi-server/package.nix
+++ b/pkgs/by-name/su/suwayomi-server/package.nix
@@ -4,6 +4,9 @@
   fetchurl,
   makeWrapper,
   jdk21_headless,
+  xvfb-run,
+  runCommand,
+  jetbrains,
   nixosTests,
 }:
 
@@ -13,11 +16,11 @@ in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "suwayomi-server";
-  version = "2.1.1867";
+  version = "2.3.2243";
 
   src = fetchurl {
     url = "https://github.com/Suwayomi/Suwayomi-Server/releases/download/v${finalAttrs.version}/Suwayomi-Server-v${finalAttrs.version}.jar";
-    hash = "sha256-UeMHwlgeThoAKZGrPjp3UDyLB0xCaVmHqYSnOC0Kxa8=";
+    hash = "sha256-ghFBsy4XDUoC08vf7Vd+2PB70iOD/19BMuu1rkDpjdU=";
   };
 
   nativeBuildInputs = [
@@ -29,15 +32,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
-      --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
+    makeWrapper ${xvfb-run}/bin/xvfb-run $out/bin/tachidesk-server \
+      --add-flags "-a ${jdk}/bin/java -Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
 
     runHook postBuild
   '';
 
-  passthru.tests = {
-    suwayomi-server-with-auth = nixosTests.suwayomi-server.with-auth;
-    suwayomi-server-without-auth = nixosTests.suwayomi-server.without-auth;
+  passthru = {
+    kcefRuntime = runCommand "suwayomi-server-kcef-runtime" { } ''
+      mkdir -p $out
+      ln -s ${jetbrains.jdk-21}/lib/openjdk/lib/* $out/
+      ln -s ${jetbrains.jdk-21}/lib/openjdk/release $out/release
+    '';
+
+    tests = {
+      suwayomi-server-with-auth = nixosTests.suwayomi-server.with-auth;
+      suwayomi-server-without-auth = nixosTests.suwayomi-server.without-auth;
+    };
   };
 
   meta = {
