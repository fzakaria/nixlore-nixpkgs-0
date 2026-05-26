From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Tue, 26 May 2026 17:06:08 +0000
Message-ID: <489883.c4546624046@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4546624046
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any luck with 1.1.3? It has `naive` support.

Using 1.1.4 with this crashes when trying to run core:

nixos-disable-setuid-request.patch
```patch
index 37b69be..2d458f3 100644
--- a/src/global/Configs.cpp
+++ b/src/global/Configs.cpp
@@ -45,6 +45,12 @@ namespace Configs {
     }
 
     QString FindCoreRealPath() {
+        // find in PATH first
+        QString path_for_nixos = QStandardPaths::findExecutable("ThroneCore");
+        if (!path_for_nixos.isEmpty()) {
+            return path_for_nixos;
+        }
+
         auto fn = QApplication::applicationDirPath() + "/ThroneCore";
 #ifdef Q_OS_WIN
         fn += ".exe";
diff --git a/src/ui/mainwindow.cpp b/src/ui/mainwindow.cpp
index 9acfee4..c0c313a 100644
--- a/src/ui/mainwindow.cpp
+++ b/src/ui/mainwindow.cpp
@@ -195,8 +195,7 @@
     runOnNewThread([=, this] {GetDeviceDetails(); });

     // Prepare core
-    auto core_path = QApplication::applicationDirPath() + "/";
-    core_path += "ThroneCore";
+    auto core_path = Configs::FindCoreRealPath();

     bool coreDebugMode = (Configs::dataManager->settingsRepo->log_level == "debug");
```
Possibly https://github.com/throneproj/Throne/issues/1474 & https://github.com/throneproj/Throne/issues/1456
> Throne now requires the core to be in the same folder as the GUI and the naming should as well be preserved exactly as the released zip releases
