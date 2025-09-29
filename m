From: "Wassim Vitols" <wassim.vitols@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter: set permissions on the frameworks when codesign and lipo are called. set permissions on the built app bundle.
Date: Mon, 29 Sep 2025 04:12:04 +0000
Message-ID: <447070.patch.0f91262e4848@nixpkgs.nixlore.dev>
In-Reply-To: <447070@nixpkgs.nixlore.dev>
References: <447070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447070/commits/0f91262e4848132396fd2ff232ea4c630987a206
X-GitHub-Login: wav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/macos-ios-set-perissions.patch    | 112 -----------------
 .../patches/macos-ios-set-permissions.patch   | 114 ++++++++++++++++++
 2 files changed, 114 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-perissions.patch
 create mode 100644 pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-permissions.patch

diff --git a/pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-perissions.patch b/pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-perissions.patch
deleted file mode 100644
index bba795e356f1..000000000000
--- a/pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-perissions.patch
+++ /dev/null
@@ -1,112 +0,0 @@
-Subject: [PATCH] Set permissions on the frameworks when codesign and lipo are called. Set permissions on the built app bundle.
----
-Index: packages/flutter_tools/bin/xcode_backend.dart
-IDEA additional info:
-Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
-<+>UTF-8
-===================================================================
-diff --git a/packages/flutter_tools/bin/xcode_backend.dart b/packages/flutter_tools/bin/xcode_backend.dart
---- a/packages/flutter_tools/bin/xcode_backend.dart	(revision d693b4b9dbac2acd4477aea4555ca6dcbea44ba2)
-+++ b/packages/flutter_tools/bin/xcode_backend.dart	(revision 5e10f063458657b478441565205aba357fa0ace2)
-@@ -378,6 +378,12 @@
-   }
- 
-   void _codesignFramework(String expandedCodeSignIdentity, String frameworkPath) {
-+    final frameworkDir = File(frameworkPath).parent.path;
-+    runSync('chmod', <String>[
-+      '-R',
-+      'u+w',
-+      frameworkDir
-+    ]);
-     runSync('codesign', <String>[
-       '--force',
-       '--verbose',
-@@ -565,6 +571,13 @@
-     streamOutput('done');
-     streamOutput(' └─Compiling, linking and signing...');
- 
-+    // set the permissions so we can deploy to the simulator
-+    runSync('chmod', <String>[
-+      '-R',
-+      '755',
-+      projectPath,
-+    ]);
-+
-     echo('Project $projectPath built and packaged successfully.');
-   }
- 
-Index: packages/flutter_tools/lib/src/build_system/targets/darwin.dart
-IDEA additional info:
-Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
-<+>UTF-8
-===================================================================
-diff --git a/packages/flutter_tools/lib/src/build_system/targets/darwin.dart b/packages/flutter_tools/lib/src/build_system/targets/darwin.dart
---- a/packages/flutter_tools/lib/src/build_system/targets/darwin.dart	(revision d693b4b9dbac2acd4477aea4555ca6dcbea44ba2)
-+++ b/packages/flutter_tools/lib/src/build_system/targets/darwin.dart	(revision 5e10f063458657b478441565205aba357fa0ace2)
-@@ -3,11 +3,12 @@
- // found in the LICENSE file.
- 
- import 'package:meta/meta.dart';
-+import 'package:path/path.dart' as path;
- 
- import '../../artifacts.dart';
- import '../../base/io.dart';
- import '../../build_info.dart';
--import '../../globals.dart' as globals show stdio;
-+import '../../globals.dart' as globals show stdio, os;
- import '../build_system.dart';
- 
- abstract class UnpackDarwin extends Target {
-@@ -91,6 +92,9 @@
-       return;
-     }
- 
-+    final A_directoryPath = path.dirname(frameworkBinaryPath);
-+    globals.os.chmod(environment.fileSystem.directory(A_directoryPath), '755');
-+
-     // Thin in-place.
-     final ProcessResult extractResult = await environment.processManager.run(<String>[
-       'lipo',
-Index: packages/flutter_tools/lib/src/build_system/targets/ios.dart
-IDEA additional info:
-Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
-<+>UTF-8
-===================================================================
-diff --git a/packages/flutter_tools/lib/src/build_system/targets/ios.dart b/packages/flutter_tools/lib/src/build_system/targets/ios.dart
---- a/packages/flutter_tools/lib/src/build_system/targets/ios.dart	(revision d693b4b9dbac2acd4477aea4555ca6dcbea44ba2)
-+++ b/packages/flutter_tools/lib/src/build_system/targets/ios.dart	(revision 5e10f063458657b478441565205aba357fa0ace2)
-@@ -3,6 +3,7 @@
- // found in the LICENSE file.
- 
- import 'package:meta/meta.dart';
-+import 'package:path/path.dart' as path;
- import 'package:unified_analytics/unified_analytics.dart';
- 
- import '../../artifacts.dart';
-@@ -891,6 +892,26 @@
-   if (codesignIdentity == null || codesignIdentity.isEmpty) {
-     codesignIdentity = '-';
-   }
-+  final frameworkDir = path.dirname(binary.path);
-+  final ProcessResult chmodResult = environment.processManager.runSync(<String>[
-+    'chmod',
-+    '-R',
-+    '755',
-+    frameworkDir,
-+  ]);
-+  if (chmodResult.exitCode != 0) {
-+    final String stdout = (chmodResult.stdout as String).trim();
-+    final String stderr = (chmodResult.stderr as String).trim();
-+    final output = StringBuffer();
-+    output.writeln('Failed ''chmod +R 755 ${frameworkDir}''');
-+    if (stdout.isNotEmpty) {
-+      output.writeln(stdout);
-+    }
-+    if (stderr.isNotEmpty) {
-+      output.writeln(stderr);
-+    }
-+    throw Exception(output.toString());
-+  }
-   final ProcessResult result = environment.processManager.runSync(<String>[
-     'codesign',
-     '--force',
diff --git a/pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-permissions.patch b/pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-permissions.patch
new file mode 100644
index 000000000000..977099752559
--- /dev/null
+++ b/pkgs/development/compilers/flutter/versions/3_35/patches/macos-ios-set-permissions.patch
@@ -0,0 +1,114 @@
+Subject: [PATCH] Set permissions on the frameworks when codesign and lipo are called. Set permissions on the built app bundle.
+---
+Index: packages/flutter_tools/bin/xcode_backend.dart
+IDEA additional info:
+Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
+<+>UTF-8
+===================================================================
+diff --git a/packages/flutter_tools/bin/xcode_backend.dart b/packages/flutter_tools/bin/xcode_backend.dart
+--- a/packages/flutter_tools/bin/xcode_backend.dart	(revision d693b4b9dbac2acd4477aea4555ca6dcbea44ba2)
++++ b/packages/flutter_tools/bin/xcode_backend.dart	(revision f50a62d973f7a592fc1167ae37e4d39e9bc1ede4)
+@@ -378,6 +378,12 @@
+   }
+ 
+   void _codesignFramework(String expandedCodeSignIdentity, String frameworkPath) {
++    final frameworkDir = File(frameworkPath).parent.path;
++    runSync('chmod', <String>[
++      '-R',
++      'u+w',
++      frameworkDir
++    ]);
+     runSync('codesign', <String>[
+       '--force',
+       '--verbose',
+@@ -565,6 +571,15 @@
+     streamOutput('done');
+     streamOutput(' └─Compiling, linking and signing...');
+ 
++    // set the permissions so we can deploy to the simulator
++    runSync('chmod', <String>[
++      '-R',
++      '755',
++      "${projectPath}/build/${platform.name}/",
++    ],
++      allowFail: true,
++    );
++
+     echo('Project $projectPath built and packaged successfully.');
+   }
+ 
+Index: packages/flutter_tools/lib/src/build_system/targets/darwin.dart
+IDEA additional info:
+Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
+<+>UTF-8
+===================================================================
+diff --git a/packages/flutter_tools/lib/src/build_system/targets/darwin.dart b/packages/flutter_tools/lib/src/build_system/targets/darwin.dart
+--- a/packages/flutter_tools/lib/src/build_system/targets/darwin.dart	(revision d693b4b9dbac2acd4477aea4555ca6dcbea44ba2)
++++ b/packages/flutter_tools/lib/src/build_system/targets/darwin.dart	(revision 5e10f063458657b478441565205aba357fa0ace2)
+@@ -3,11 +3,12 @@
+ // found in the LICENSE file.
+ 
+ import 'package:meta/meta.dart';
++import 'package:path/path.dart' as path;
+ 
+ import '../../artifacts.dart';
+ import '../../base/io.dart';
+ import '../../build_info.dart';
+-import '../../globals.dart' as globals show stdio;
++import '../../globals.dart' as globals show stdio, os;
+ import '../build_system.dart';
+ 
+ abstract class UnpackDarwin extends Target {
+@@ -91,6 +92,9 @@
+       return;
+     }
+ 
++    final A_directoryPath = path.dirname(frameworkBinaryPath);
++    globals.os.chmod(environment.fileSystem.directory(A_directoryPath), '755');
++
+     // Thin in-place.
+     final ProcessResult extractResult = await environment.processManager.run(<String>[
+       'lipo',
+Index: packages/flutter_tools/lib/src/build_system/targets/ios.dart
+IDEA additional info:
+Subsystem: com.intellij.openapi.diff.impl.patch.CharsetEP
+<+>UTF-8
+===================================================================
+diff --git a/packages/flutter_tools/lib/src/build_system/targets/ios.dart b/packages/flutter_tools/lib/src/build_system/targets/ios.dart
+--- a/packages/flutter_tools/lib/src/build_system/targets/ios.dart	(revision d693b4b9dbac2acd4477aea4555ca6dcbea44ba2)
++++ b/packages/flutter_tools/lib/src/build_system/targets/ios.dart	(revision 5e10f063458657b478441565205aba357fa0ace2)
+@@ -3,6 +3,7 @@
+ // found in the LICENSE file.
+ 
+ import 'package:meta/meta.dart';
++import 'package:path/path.dart' as path;
+ import 'package:unified_analytics/unified_analytics.dart';
+ 
+ import '../../artifacts.dart';
+@@ -891,6 +892,26 @@
+   if (codesignIdentity == null || codesignIdentity.isEmpty) {
+     codesignIdentity = '-';
+   }
++  final frameworkDir = path.dirname(binary.path);
++  final ProcessResult chmodResult = environment.processManager.runSync(<String>[
++    'chmod',
++    '-R',
++    '755',
++    frameworkDir,
++  ]);
++  if (chmodResult.exitCode != 0) {
++    final String stdout = (chmodResult.stdout as String).trim();
++    final String stderr = (chmodResult.stderr as String).trim();
++    final output = StringBuffer();
++    output.writeln('Failed ''chmod +R 755 ${frameworkDir}''');
++    if (stdout.isNotEmpty) {
++      output.writeln(stdout);
++    }
++    if (stderr.isNotEmpty) {
++      output.writeln(stderr);
++    }
++    throw Exception(output.toString());
++  }
+   final ProcessResult result = environment.processManager.runSync(<String>[
+     'codesign',
+     '--force',
