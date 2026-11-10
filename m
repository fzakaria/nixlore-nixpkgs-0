From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] sweethome3d: remove SourceForge onboarding and upsell button
Date: Tue, 10 Nov 2026 21:26:51 +0000
Message-ID: <586416.patch.dbc462c1ac76@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/dbc462c1ac767ddb40f5e9206f4a1f00c1348002
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d/linux.nix         |  4 +-
 pkgs/by-name/sw/sweethome3d/package.nix       |  1 +
 .../remove-sourceforge-support.patch          | 67 +++++++++++++++++++
 3 files changed, 69 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/sw/sweethome3d/remove-sourceforge-support.patch

diff --git a/pkgs/by-name/sw/sweethome3d/linux.nix b/pkgs/by-name/sw/sweethome3d/linux.nix
index 4417b1cbb67e..1d9972de267f 100644
--- a/pkgs/by-name/sw/sweethome3d/linux.nix
+++ b/pkgs/by-name/sw/sweethome3d/linux.nix
@@ -77,9 +77,7 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
-    substituteInPlace src/com/eteks/sweethome3d/SweetHome3DBootstrap.java \
-      --replace-fail '"com.eteks.sweethome3d",' \
-        '"com.eteks.sweethome3d", "com.sm.sweethome3d",'
+    rm -r src/com/sm
 
     addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
     autoPatchelf lib
diff --git a/pkgs/by-name/sw/sweethome3d/package.nix b/pkgs/by-name/sw/sweethome3d/package.nix
index a11500546daa..91c881eb6501 100644
--- a/pkgs/by-name/sw/sweethome3d/package.nix
+++ b/pkgs/by-name/sw/sweethome3d/package.nix
@@ -18,6 +18,7 @@ let
   patches = [
     ./build-xml.patch
     ./config.patch
+    ./remove-sourceforge-support.patch
   ];
 
   meta = {
diff --git a/pkgs/by-name/sw/sweethome3d/remove-sourceforge-support.patch b/pkgs/by-name/sw/sweethome3d/remove-sourceforge-support.patch
new file mode 100644
index 000000000000..166128672048
--- /dev/null
+++ b/pkgs/by-name/sw/sweethome3d/remove-sourceforge-support.patch
@@ -0,0 +1,67 @@
+--- a/src/com/eteks/sweethome3d/SweetHome3D.java
++++ b/src/com/eteks/sweethome3d/SweetHome3D.java
+@@ -99,7 +99,6 @@
+ import com.eteks.sweethome3d.viewcontroller.HomeController;
+ import com.eteks.sweethome3d.viewcontroller.View;
+ import com.eteks.sweethome3d.viewcontroller.ViewFactory;
+-import com.sm.sweethome3d.sourceforge.SourceForgeSupport;
+ 
+ /**
+  * Sweet Home 3D main class. Sweet Home 3D accepts the parameter
+@@ -487,8 +486,6 @@
+ 
+     addComponent3DRenderingErrorObserver();
+ 
+-    // Detect new users before preferences file is created and download remote configuration
+-    SourceForgeSupport.initialize();
+     getUserPreferences();
+     try {
+       // Set User Agent to follow statistics on used operating systems
+@@ -514,12 +511,7 @@
+     // Run everything else in Event Dispatch Thread
+     EventQueue.invokeLater(new Runnable() {
+       public void run() {
+-        // Display onboarding to new users before any home
+-        SourceForgeSupport.showOnboardingIfNeeded(getUserPreferences(), new Runnable() {
+-            public void run() {
+-              SweetHome3D.this.start(args);
+-            }
+-          });
++        SweetHome3D.this.start(args);
+       }
+     });
+   }
+@@ -780,14 +772,6 @@
+    * This method is executed from Event Dispatch Thread.
+    */
+   protected void start(final String [] args) {
+-    // Open homes requested during onboarding (from Finder or Dock under macOS) once it's closed
+-    if (SourceForgeSupport.runAfterOnboarding(new Runnable() {
+-          public void run() {
+-            start(args);
+-          }
+-        })) {
+-      return;
+-    }
+     startAfterOnboarding(args);
+   }
+ 
+--- a/src/com/eteks/sweethome3d/swing/HomePane.java
++++ b/src/com/eteks/sweethome3d/swing/HomePane.java
+@@ -213,7 +213,6 @@
+ import com.eteks.sweethome3d.tools.URLContent;
+ import com.eteks.sweethome3d.viewcontroller.ContentManager;
+ import com.eteks.sweethome3d.viewcontroller.ExportableView;
+-import com.sm.sweethome3d.sourceforge.SourceForgeSupport;
+ import com.eteks.sweethome3d.viewcontroller.FurnitureController;
+ import com.eteks.sweethome3d.viewcontroller.HomeController;
+ import com.eteks.sweethome3d.viewcontroller.HomeController3D;
+@@ -2638,8 +2637,6 @@
+     }
+ 
+     addActionToToolBar(ActionType.HELP, toolBar);
+-    // Add the button controlled by the remote configuration of the SourceForge version
+-    SourceForgeSupport.addToolbarButton(toolBar, preferences);
+ 
+     // Remove useless separators
+     for (int i = toolBar.getComponentCount() - 1; i > 0; i--) {
