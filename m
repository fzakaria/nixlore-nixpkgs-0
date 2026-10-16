From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runelite: add darwin support
Date: Fri, 16 Oct 2026 11:37:59 +0000
Message-ID: <574810.patch.d2075a2aba4a@nixpkgs.nixlore.dev>
In-Reply-To: <574810@nixpkgs.nixlore.dev>
References: <574810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574810/commits/d2075a2aba4af0ad95c1243b2ffb27791abf6664
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build upstream's native macOS launcher (packr) and install a RuneLite.app
laid out like upstream's, with the JRE symlinked in. The launcher then
relaunches the bundle for the client, so the client also shows up as
RuneLite rather than java. This needs the dropt and sajson submodules.

The launcher's self-update, which would replace the read-only bundle,
is patched out on darwin.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ru/runelite/package.nix | 68 ++++++++++++++++++++++++----
 1 file changed, 60 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/runelite/package.nix b/pkgs/by-name/ru/runelite/package.nix
index 4454cde4b5af..e605072c9bd3 100644
--- a/pkgs/by-name/ru/runelite/package.nix
+++ b/pkgs/by-name/ru/runelite/package.nix
@@ -5,6 +5,7 @@
   copyDesktopItems,
   makeDesktopItem,
   makeWrapper,
+  cmake,
   gradle,
   jdk17,
   jre,
@@ -21,10 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "runelite";
     repo = "launcher";
     tag = finalAttrs.version;
-    hash = "sha256-1IUjbZEvoHb2Fer16rIvi6shMsol+hiPLQleXHRVLEU=";
+    # native/{dropt,sajson} for the macOS launcher
+    fetchSubmodules = true;
+    hash = "sha256-obT2/n8RFz2TK0GHv4eD+VUann1Xa+JaHgYTtw1Gn4I=";
   };
 
-  desktopItems = [
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
     (makeDesktopItem {
       name = "RuneLite";
       type = "Application";
@@ -38,24 +41,57 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # On macOS the launcher would try to replace its (read-only) app bundle with
+  # a newer release
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/main/java/net/runelite/launcher/Updater.java \
+      --replace-fail "var update = findAvailableUpdate(bootstrap);" "if (true) return; var update = findAvailableUpdate(bootstrap);"
+  '';
+
   nativeBuildInputs = [
     gradle
     makeWrapper
-    copyDesktopItems
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cmake ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ copyDesktopItems ];
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
   };
 
-  gradleFlags = [ "-Dorg.gradle.java.home=${jdk17}" ];
+  # Java's dual-stack sockets prevent Gradle from connecting to its daemon
+  # inside the Darwin sandbox.
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+  # gradle's mitm-cache proxy and daemon listen on localhost
+  __darwinAllowLocalNetworking = true;
+
+  gradleFlags = [
+    "-Dorg.gradle.java.home=${jdk17}"
+    # Without it, the RuneLite splash, icon and runelite.net links are left
+    # out of launcher.properties, as for upstream's unofficial builds.
+    "-PRUNELITE_BUILD=runelite"
+  ];
 
-  gradleBuildTask = "shadowJar";
+  # filterOsx renders osx/Info.plist for the app bundle
+  gradleBuildTask = "shadowJar" + lib.optionalString stdenv.hostPlatform.isDarwin " filterOsx";
+
+  # cmake only builds the macOS native launcher (packr), see postBuild
+  dontUseCmakeConfigure = true;
+
+  # Upstream's macOS launcher runs the JVM inside the app bundle's process and
+  # relaunches itself for the client, so both get the RuneLite name and icon.
+  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cmake -S native -B native/build -DCMAKE_BUILD_TYPE=Release -DJAVA_HOME=${jdk17.home}
+    cmake --build native/build
+  '';
 
   installPhase = ''
     runHook preInstall
-
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/share/icons
     mkdir -p $out/share/applications
 
@@ -70,7 +106,23 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }" \
       --add-flags "-jar $out/share/RuneLite.jar"
+  ''
+  # Same layout as upstream's build-osx-*.sh, with the JRE symlinked in
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    app=$out/Applications/RuneLite.app/Contents
+    mkdir -p $app/MacOS $app/Resources $out/bin
+
+    install -Dm755 native/build/src/RuneLite $app/MacOS/RuneLite
+    cp build/filtered-resources/Info.plist $app
+    cp build/libs/RuneLite.jar $app/Resources
+    cp packr/macos-aarch64-config.json $app/Resources/config.json
+    cp osx/runelite.icns $app/Resources/icons.icns
+    ln -s ${jre.home} $app/Resources/jre
 
+    # not a symlink: the launcher finds config.json via its own path
+    makeWrapper $app/MacOS/RuneLite $out/bin/runelite
+  ''
+  + ''
     runHook postInstall
   '';
 
@@ -89,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
       moody
       iedame
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "runelite";
   };
 })
