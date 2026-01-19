From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: add wayland window icon
Date: Mon, 19 Jan 2026 13:34:56 +0000
Message-ID: <481633.patch.b99d615e4499@nixpkgs.nixlore.dev>
In-Reply-To: <481633@nixpkgs.nixlore.dev>
References: <481633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481633/commits/b99d615e449915f98b98b2eabc473c928e5a153b
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forge-mtg/WmClassAgent.java | 23 +++++++++++++++++++++
 pkgs/by-name/fo/forge-mtg/package.nix       |  8 +++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/fo/forge-mtg/WmClassAgent.java

diff --git a/pkgs/by-name/fo/forge-mtg/WmClassAgent.java b/pkgs/by-name/fo/forge-mtg/WmClassAgent.java
new file mode 100644
index 000000000000..420d14d4c0a0
--- /dev/null
+++ b/pkgs/by-name/fo/forge-mtg/WmClassAgent.java
@@ -0,0 +1,23 @@
+import java.awt.Toolkit;
+import java.lang.instrument.Instrumentation;
+import java.lang.reflect.Field;
+
+/**
+ * Java agent that sets the AWT application class name for proper
+ * window icon matching on Linux (Wayland/X11).
+ *
+ * Usage: -javaagent:wm-class-agent.jar=forge
+ */
+class WmClassAgent {
+    public static void premain(String agentArgs, Instrumentation inst) {
+        try {
+            Toolkit toolkit = Toolkit.getDefaultToolkit();
+            if ("sun.awt.X11.XToolkit".equals(toolkit.getClass().getName())) {
+                Field f = toolkit.getClass().getDeclaredField("awtAppClassName");
+                f.setAccessible(true);
+                f.set(toolkit, agentArgs != null ? agentArgs : "java");
+            }
+        } catch (Exception ignored) {
+        }
+    }
+}
diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 0c0f1848403a..a28e4a67f3a7 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -61,6 +61,7 @@ maven.buildMavenPackage {
         };
       };
       icon = "forge-mtg";
+      startupWMClass = "forge";
       comment = "Magic: the Gathering card game with rules enforcement";
       desktopName = "Forge MTG";
       genericName = "Card Game";
@@ -100,6 +101,12 @@ maven.buildMavenPackage {
     mkdir -p $out/share/icons/hicolor/128x128/apps
     magick AppIcon.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/forge-mtg.png
 
+    # Build a Java agent to set WM_CLASS for proper window icon matching on Linux.
+    ${openjdk}/bin/javac ${./WmClassAgent.java} -d $TMPDIR/wm-class-agent
+    echo "Premain-Class: WmClassAgent" > $TMPDIR/wm-class-agent/MANIFEST.MF
+    ${openjdk}/bin/jar cfm $out/share/forge/wm-class-agent.jar \
+      $TMPDIR/wm-class-agent/MANIFEST.MF -C $TMPDIR/wm-class-agent WmClassAgent.class
+
     runHook postInstall
   '';
 
@@ -128,6 +135,7 @@ maven.buildMavenPackage {
         } \
         --set JAVA_HOME ${openjdk}/lib/openjdk \
         --set SENTRY_DSN "" \
+        --set JDK_JAVA_OPTIONS "--add-opens java.desktop/sun.awt.X11=ALL-UNNAMED -javaagent:$out/share/forge/wm-class-agent.jar=forge" \
         $PREFIX_CMD
     done
   '';
