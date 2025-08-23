From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitwatch: init at 1.5.0
Date: Sat, 23 Aug 2025 13:45:45 +0000
Message-ID: <436201.patch.cb77d5925919@nixpkgs.nixlore.dev>
In-Reply-To: <436201@nixpkgs.nixlore.dev>
References: <436201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436201/commits/cb77d592591942a730ff7f6567d377fa7b2886e2
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitwatch/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ji/jitwatch/package.nix

diff --git a/pkgs/by-name/ji/jitwatch/package.nix b/pkgs/by-name/ji/jitwatch/package.nix
new file mode 100644
index 000000000000..6b6bc283894e
--- /dev/null
+++ b/pkgs/by-name/ji/jitwatch/package.nix
@@ -0,0 +1,82 @@
+{
+  maven,
+  lib,
+  fetchFromGitHub,
+  openjdk,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+let
+  jdk = openjdk.override {
+    enableJavaFX = true;
+  };
+in
+maven.buildMavenPackage rec {
+  pname = "jitwatch";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "AdoptOpenJDK";
+    repo = "jitwatch";
+    tag = version;
+    hash = "sha256-ytLjIxfFqy56FsfZUMI7kuOCFr8xKUl8cGpQFM99+0E=";
+  };
+
+  mvnHash = "sha256-J25Ff0xbyKzKPA5MRj4+S43sLKwaSC8SvectmxRoiVI=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jitwatch";
+      exec = "jitwatch";
+      terminal = false;
+      desktopName = "JITWatch";
+      genericName = "Log analyser and visualiser for the HotSpot JIT compiler";
+      comment = "Inspect inlining decisions, hot methods, bytecode, and assembly. View results in the JavaFX user interface.";
+      categories = [
+        "Development"
+        "Debugger"
+        "Profiling"
+        "Java"
+      ];
+      startupWMClass = "org.adoptopenjdk.jitwatch.ui.main.JITWatchUI";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ui/target/jitwatch-ui-shaded.jar $out/share/jitwatch/jitwatch.jar
+    makeWrapper ${lib.getExe' jdk "java"} $out/bin/jitwatch \
+      --add-flags "-jar $out/share/jitwatch/jitwatch.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Log analyser and visualiser for the HotSpot JIT compiler";
+    longDescription = ''
+      Log analyser / visualiser for Java HotSpot JIT compiler.
+      Inspect inlining decisions, hot methods, bytecode, and assembly.
+      View results in the JavaFX user interface.
+    '';
+    homepage = "https://github.com/AdoptOpenJDK/jitwatch/wiki";
+    changelog = "https://github.com/AdoptOpenJDK/jitwatch/releases/tag/${version}";
+    license = lib.licenses.bsd2;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+    mainProgram = "jitwatch";
+    maintainers = [ lib.maintainers.progrm_jarvis ];
+    inherit (jdk.meta) platforms;
+  };
+}
