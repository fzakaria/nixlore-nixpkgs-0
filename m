From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.powerdevil: improve reproducibility by adding explicit dep
Date: Thu, 15 Jan 2026 13:18:12 +0000
Message-ID: <480370.patch.45a0ef6b4260@nixpkgs.nixlore.dev>
In-Reply-To: <480370@nixpkgs.nixlore.dev>
References: <480370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480370/commits/45a0ef6b4260d73c039be6e950e10822f2100884
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #467100
---
 pkgs/kde/plasma/powerdevil/default.nix             |  2 ++
 pkgs/kde/plasma/powerdevil/rb-batterymonitor.patch | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/kde/plasma/powerdevil/rb-batterymonitor.patch

diff --git a/pkgs/kde/plasma/powerdevil/default.nix b/pkgs/kde/plasma/powerdevil/default.nix
index 095a45beb866..87d964fbb346 100644
--- a/pkgs/kde/plasma/powerdevil/default.nix
+++ b/pkgs/kde/plasma/powerdevil/default.nix
@@ -10,6 +10,8 @@ mkKdeDerivation {
   patches = [
     # https://invent.kde.org/plasma/powerdevil/-/merge_requests/595
     ./rb-brightness.patch
+    # https://invent.kde.org/plasma/powerdevil/-/merge_requests/595
+    ./rb-batterymonitor.patch
   ];
   extraNativeBuildInputs = [ pkg-config ];
   extraBuildInputs = [
diff --git a/pkgs/kde/plasma/powerdevil/rb-batterymonitor.patch b/pkgs/kde/plasma/powerdevil/rb-batterymonitor.patch
new file mode 100644
index 000000000000..b5808138734f
--- /dev/null
+++ b/pkgs/kde/plasma/powerdevil/rb-batterymonitor.patch
@@ -0,0 +1,10 @@
+diff --git a/applets/batterymonitor/CMakeLists.txt b/applets/batterymonitor/CMakeLists.txt
+index 28e52d26..3f2bf985 100644
+--- a/applets/batterymonitor/CMakeLists.txt
++++ b/applets/batterymonitor/CMakeLists.txt
+@@ -19,3 +19,5 @@ plasma_add_applet(org.kde.plasma.battery
+         main.xml
+     GENERATE_APPLET_CLASS
+ )
++
++add_dependencies(org.kde.plasma.battery batterymonitorplugin)
