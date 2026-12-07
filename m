From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.*: add platform required FFM library to LD_LIBRARY_PATH
Date: Mon, 07 Dec 2026 16:10:28 +0000
Message-ID: <598810.patch.58098b25cc7f@nixpkgs.nixlore.dev>
In-Reply-To: <598810@nixpkgs.nixlore.dev>
References: <598810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598810/commits/58098b25cc7f274fe8b137fbdebb980b6f803bf5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26173a3ff90a6d0d179b0ad3c911fc93afca7c52)
---
 .../editors/jetbrains/builder/linux.nix       | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index 2a7987d36d35..22c29784703b 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -91,6 +91,20 @@ lib.extendMkDerivation {
 
       vmoptsIDE = if hiName == "WEBSTORM" then "WEBIDE" else hiName;
       vmoptsFile = lib.optionalString (vmopts != null) (writeText vmoptsName vmopts);
+
+      # JetBrains IDEs's core platform uses FFM instead of JNA.
+      # So these libs are injected as both LD_LIBRARY_PATH (for FFM) as well as the
+      # JNA library path (which plugins use; for compatibility).
+      platformLibs = [
+        # keep-sorted start
+        e2fsprogs
+        libnotify
+        libsecret
+        udev
+        # keep-sorted end
+      ];
+      jnaLibraryPath = lib.makeLibraryPath platformLibs;
+      ldLibraryPath = lib.makeLibraryPath (platformLibs ++ extraLdPath);
     in
     {
       inherit desktopItem vmoptsIDE vmoptsFile;
@@ -162,14 +176,7 @@ lib.extendMkDerivation {
             exit 1
           fi
         fi
-        echo -Djna.library.path=${
-          lib.makeLibraryPath [
-            e2fsprogs
-            libnotify
-            libsecret
-            udev
-          ]
-        } >> $vmopts_file
+        echo -Djna.library.path=${jnaLibraryPath} >> $vmopts_file
       ''
       + postPatch;
 
@@ -208,7 +215,7 @@ lib.extendMkDerivation {
               ]
             }" \
             --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
-            --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdPath}" \
+            --prefix LD_LIBRARY_PATH : "${ldLibraryPath}" \
             ${lib.concatStringsSep " " extraWrapperArgs} \
             --set-default JDK_HOME "$jdk" \
             --set-default ANDROID_JAVA_HOME "$jdk" \
