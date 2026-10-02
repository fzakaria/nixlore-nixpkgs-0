From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osp-tracker: init at 6.3.5
Date: Fri, 02 Oct 2026 02:44:46 +0000
Message-ID: <569268.patch.e2e8655c97a2@nixpkgs.nixlore.dev>
In-Reply-To: <569268@nixpkgs.nixlore.dev>
References: <569268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569268/commits/e2e8655c97a2ad3e8ef2d019a99c7e9ab6c021ef
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/os/osp-tracker/package.nix | 138 ++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/os/osp-tracker/package.nix

diff --git a/pkgs/by-name/os/osp-tracker/package.nix b/pkgs/by-name/os/osp-tracker/package.nix
new file mode 100644
index 000000000000..3f199f7beda3
--- /dev/null
+++ b/pkgs/by-name/os/osp-tracker/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  copyDesktopItems,
+  fetchFromGitHub,
+  jdk,
+  jre,
+  makeDesktopItem,
+  makeWrapper,
+  stripJavaArchivesHook,
+  nix-update-script,
+}:
+
+let
+  runtimeLibraries = [
+    "xuggle-xuggler-server-all.jar"
+    "logback-classic.jar"
+    "logback-core.jar"
+    "slf4j-api.jar"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "osp-tracker";
+  version = "6.3.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  srcs = [
+    (fetchFromGitHub {
+      name = "tracker";
+      owner = "OpenSourcePhysics";
+      repo = "tracker";
+      tag = "version_${finalAttrs.version}";
+      hash = "sha256-FHjQ6ey9Zl9t6+SXmzqiDlZ2nR7nYIB0bL8IWGjmVo4=";
+    })
+    (fetchFromGitHub {
+      name = "osp";
+      owner = "OpenSourcePhysics";
+      repo = "osp";
+      tag = "version_${finalAttrs.version}";
+      hash = "sha256-wFdVte0GaY+B4sIfAlcr9Y48ecKOOPDB7rB2dQxjWz8=";
+    })
+  ];
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    jdk
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # only build library sources, excluding demos and tests
+    mkdir -p classes
+    find osp/src/{org,javajs,swingjs} tracker/src/org -name '*.java' > java-sources.txt
+    javac -d classes -encoding UTF-8 \
+      -classpath tracker/libraries/xuggle-xuggler-server-all.jar \
+      @java-sources.txt
+
+    # resources are read from the classpath
+    cp -r osp/src/{org,javajs,swingjs} tracker/src/org classes/
+    find classes -name '*.java' -delete
+
+    cat > tracker.mf <<'EOF'
+    Main-Class: org.opensourcephysics.cabrillo.tracker.Tracker
+    Class-Path: . ${lib.concatStringsSep " " runtimeLibraries}
+    permissions: all-permissions
+    EOF
+
+    jar --create --file tracker.jar --manifest tracker.mf -C classes .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    shareDir=$out/share/java/osp-tracker
+    install -Dm444 tracker.jar $shareDir/tracker.jar
+    install -Dm444 tracker/LICENSE $out/share/licenses/osp-tracker/LICENSE
+
+    classpath=$shareDir/tracker.jar
+    for library in ${lib.escapeShellArgs runtimeLibraries}; do
+      install -Dm444 tracker/libraries/$library $shareDir/$library
+      classpath=$classpath:$shareDir/$library
+    done
+
+    # without TRACKER_HOME, the app tries to relaunch itself
+    makeWrapper ${lib.getExe jre} $out/bin/tracker \
+      --add-flags "-classpath $classpath" \
+      --add-flags org.opensourcephysics.cabrillo.tracker.Tracker \
+      --set TRACKER_HOME $shareDir
+
+    install -Dm444 \
+      tracker/src/org/opensourcephysics/cabrillo/tracker/resources/images/tracker_icon_256.png \
+      $out/share/icons/hicolor/256x256/apps/osp-tracker.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "osp-tracker";
+      desktopName = "Tracker";
+      comment = finalAttrs.meta.description;
+      exec = "tracker %f";
+      icon = "osp-tracker";
+      categories = [
+        "Education"
+        "Physics"
+      ];
+    })
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=version_(.+)" ];
+  };
+
+  meta = {
+    description = "Video analysis and modeling tool built on the Open Source Physics framework";
+    homepage = "https://opensourcephysics.github.io/tracker-website/";
+    license = lib.licenses.gpl3Plus;
+    # Xuggle video engine is a prebuilt jar containing native code
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "tracker";
+    # native code only exists for x86_64 Linux, macOS and Windows
+    platforms = [ "x86_64-linux" ];
+  };
+})
