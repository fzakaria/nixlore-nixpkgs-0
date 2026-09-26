From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-pa: fix reproducibility
Date: Sat, 26 Sep 2026 08:43:07 +0000
Message-ID: <567097.patch.27c7600bcbab@nixpkgs.nixlore.dev>
In-Reply-To: <567097@nixpkgs.nixlore.dev>
References: <567097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567097/commits/27c7600bcbab920f8ff9532400cc1eab08e96faf
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #566869
---
 pkgs/kde/plasma/plasma-pa/default.nix         |  5 +++
 .../plasma/plasma-pa/reproducible-build.patch | 43 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/kde/plasma/plasma-pa/reproducible-build.patch

diff --git a/pkgs/kde/plasma/plasma-pa/default.nix b/pkgs/kde/plasma/plasma-pa/default.nix
index 8213000dc40e..633b0649cb8f 100644
--- a/pkgs/kde/plasma/plasma-pa/default.nix
+++ b/pkgs/kde/plasma/plasma-pa/default.nix
@@ -7,6 +7,11 @@
 mkKdeDerivation {
   pname = "plasma-pa";
 
+  patches = [
+    # https://invent.kde.org/plasma/plasma-pa/-/merge_requests/431
+    ./reproducible-build.patch
+  ];
+
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
     libcanberra
diff --git a/pkgs/kde/plasma/plasma-pa/reproducible-build.patch b/pkgs/kde/plasma/plasma-pa/reproducible-build.patch
new file mode 100644
index 000000000000..153f4a42d01b
--- /dev/null
+++ b/pkgs/kde/plasma/plasma-pa/reproducible-build.patch
@@ -0,0 +1,43 @@
+commit 6cb12c0865c3584a883801d9754c8b1187df610e
+Author: Arnout Engelen <arnout@bzzt.net>
+Date:   Sat Sep 26 09:42:56 2026 +0200
+
+    fix build nondeterminism
+    
+    This is a possible fix for https://bugs.kde.org/show_bug.cgi?id=526254
+    
+    I'll admit this is a bit of a stab in the dark, but the nondeterminism
+    I observed was that the code for 'proxy' on line 14
+    of `applet/KDEDProxy.qml` was not consistently generated, and that
+    refers to `kded`, which is possibly tied to `src/kded`, in which case
+    it might make sense that 'src' would need to be included before
+    'applet'.
+    
+    The nondeterminism does appear to trigger quite easily without this
+    change (by varying the build parallelism and retrying a few times),
+    which goes away after this change.
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b5de4e1d..cd751300 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -115,8 +115,8 @@ ecm_set_disabled_deprecation_versions(QT 6.11.0
+ )
+ 
+ add_subdirectory(autotests)
+-add_subdirectory(applet)
+ add_subdirectory(src)
++add_subdirectory(applet)
+ add_subdirectory(appiumtests)
+ 
+ # add clang-format target for all our real source files
+diff --git a/applet/CMakeLists.txt b/applet/CMakeLists.txt
+index fb03cd85..6fc7ee0a 100644
+--- a/applet/CMakeLists.txt
++++ b/applet/CMakeLists.txt
+@@ -13,3 +13,5 @@ plasma_add_applet(org.kde.plasma.volume
+         main.xml
+     GENERATE_APPLET_CLASS
+ )
++
++add_dependencies(org.kde.plasma.volume plasma-volume-declarative)
