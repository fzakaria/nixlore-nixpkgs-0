From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jchempaint: init at 3.4-SNAPSHOT-2025-10-15
Date: Thu, 23 Oct 2025 01:43:14 +0000
Message-ID: <454739.patch.47715aa69c60@nixpkgs.nixlore.dev>
In-Reply-To: <454739@nixpkgs.nixlore.dev>
References: <454739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454739/commits/47715aa69c600783c1ae6637644943a9a3399870
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jchempaint/package.nix | 85 ++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/jc/jchempaint/package.nix

diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
new file mode 100644
index 000000000000..179f52abcb5b
--- /dev/null
+++ b/pkgs/by-name/jc/jchempaint/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  makeWrapper,
+  jre,
+  jdk,
+  gettext,
+  makeDesktopItem,
+  copyDesktopItems,
+  nix-update-script,
+}:
+
+maven.buildMavenPackage {
+  pname = "jchempaint";
+  version = "3.4-SNAPSHOT-2025-10-15"; # "3.4-SNAPSHOT" is the version given in the pom.xml
+
+  src = fetchFromGitHub {
+    owner = "JChemPaint";
+    repo = "jchempaint";
+    rev = "de023b6ddc1a13f5af48fa2acc8a2633c36a30fa";
+    hash = "sha256-1wcJ1qP8yZg1qe4YkpCRGidHUXc1/1eUabR3NoM6kjc=";
+  };
+
+  mvnHash = "sha256-AGDyXyEEDMjPHMlbcxninkciZ7V/ALMUS/OkgBnni18=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    gettext
+    jdk
+    copyDesktopItems
+  ];
+
+  mvnParameters = "-DskipTests";
+
+  installPhase = ''
+    runHook preInstall
+
+    # Create output directories
+    mkdir -p $out/bin $out/share/jchempaint
+
+    cp app-jar/target/JChemPaint.jar $out/share/jchempaint/jchempaint.jar
+
+    # Create wrapper script
+    makeWrapper ${jre}/bin/java $out/bin/jchempaint \
+      --add-flags "-jar $out/share/jchempaint/jchempaint.jar"
+
+    # install icons for desktop entry
+    for size in 16 32 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      cp src_icons/JChemPaint.iconset/icon_''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/jchempaint.png
+    done
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jchempaint";
+      desktopName = "JChemPaint";
+      exec = "jchempaint";
+      icon = "jchempaint";
+      categories = [
+        "Science"
+        "Education"
+        "Chemistry"
+      ];
+      terminal = false;
+      startupWMClass = "org-openscience-jchempaint-application-JChemPaint";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Chemical 2D structure editor application/applet based on the Chemistry Development Kit";
+    homepage = "https://jchempaint.github.io";
+    changelog = "https://github.com/JChemPaint/jchempaint/releases/tag/nightly";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ZZBaron ];
+    mainProgram = "jchempaint";
+  };
+}
