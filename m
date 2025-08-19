From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flutter: remove package_graph related patches
Date: Tue, 19 Aug 2025 10:35:32 +0000
Message-ID: <434957.patch.b30acab643f0@nixpkgs.nixlore.dev>
In-Reply-To: <434957@nixpkgs.nixlore.dev>
References: <434957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434957/commits/b30acab643f0989601a3f5b3e404748f5823030b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../3_32/patches/fix-native-assets.patch      | 38 --------
 ...-crash-on-missing-package-graph-json.patch | 95 -------------------
 2 files changed, 133 deletions(-)
 delete mode 100644 pkgs/development/compilers/flutter/versions/3_32/patches/fix-native-assets.patch
 delete mode 100644 pkgs/development/compilers/flutter/versions/3_35/patches/avoid-crash-on-missing-package-graph-json.patch

diff --git a/pkgs/development/compilers/flutter/versions/3_32/patches/fix-native-assets.patch b/pkgs/development/compilers/flutter/versions/3_32/patches/fix-native-assets.patch
deleted file mode 100644
index 3e266db224f3..000000000000
--- a/pkgs/development/compilers/flutter/versions/3_32/patches/fix-native-assets.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-This patch introducing error handling in the invocation of packagesWithNativeAssets within flutter_tools.
-
---- a/packages/flutter_tools/lib/src/isolated/native_assets/native_assets.dart
-+++ b/packages/flutter_tools/lib/src/isolated/native_assets/native_assets.dart
-@@ -357,7 +357,15 @@
- }
-
- Future<bool> _nativeBuildRequired(FlutterNativeAssetsBuildRunner buildRunner) async {
--  final List<String> packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  late final List<String> packagesWithNativeAssets;
-+  try {
-+    packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  } catch (error, stackTrace) {
-+    globals.logger.printTrace(
-+      'Error while checking for native assets packages: $error\n$stackTrace'
-+    );
-+    packagesWithNativeAssets = <String>[];
-+  }
-   if (packagesWithNativeAssets.isEmpty) {
-     globals.logger.printTrace(
-       'No packages with native assets. Skipping native assets compilation.',
-@@ -385,7 +393,15 @@
-   FileSystem fileSystem,
-   FlutterNativeAssetsBuildRunner buildRunner,
- ) async {
--  final List<String> packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  late final List<String> packagesWithNativeAssets;
-+  try {
-+    packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  } catch (error, stackTrace) {
-+    globals.logger.printTrace(
-+      'Error while checking for native assets packages: $error\n$stackTrace'
-+    );
-+    packagesWithNativeAssets = <String>[];
-+  }
-   if (packagesWithNativeAssets.isEmpty) {
-     globals.logger.printTrace(
-       'No packages with native assets. Skipping native assets compilation.',
diff --git a/pkgs/development/compilers/flutter/versions/3_35/patches/avoid-crash-on-missing-package-graph-json.patch b/pkgs/development/compilers/flutter/versions/3_35/patches/avoid-crash-on-missing-package-graph-json.patch
deleted file mode 100644
index a81ea1996e0e..000000000000
--- a/pkgs/development/compilers/flutter/versions/3_35/patches/avoid-crash-on-missing-package-graph-json.patch
+++ /dev/null
@@ -1,95 +0,0 @@
-Prevent crashes due to missing or incomplete package_graph.json
-
-Modify package graph parsing to safely handle missing package_graph.json file
-and missing dependencies or devDependencies entries by using empty defaults
-instead of throwing errors.
-
---- a/packages/flutter_tools/lib/src/package_graph.dart
-+++ b/packages/flutter_tools/lib/src/package_graph.dart
-@@ -36,18 +36,9 @@
-     isExclusiveDevDependency: true,
-   );
-
--  final List<String>? dependencies = packageGraph.dependencies[project.manifest.appName];
--  if (dependencies == null) {
--    throwToolExit('''
--Failed to parse ${packageGraph.file.path}: dependencies for `${project.manifest.appName}` missing.
--Try running `flutter pub get`''');
--  }
--  final List<String>? devDependencies = packageGraph.devDependencies[project.manifest.appName];
--  if (devDependencies == null) {
--    throwToolExit('''
--Failed to parse ${packageGraph.file.path}: devDependencies for `${project.manifest.appName}` missing.
--Try running `flutter pub get`''');
--  }
-+  final List<String> dependencies = packageGraph.dependencies[project.manifest.appName] ?? <String>[];
-+  final List<String> devDependencies = packageGraph.devDependencies[project.manifest.appName] ?? <String>[];
-+
-   final packageNamesToVisit = <String>[...dependencies, ...devDependencies];
-   while (packageNamesToVisit.isNotEmpty) {
-     final String current = packageNamesToVisit.removeLast();
-@@ -55,13 +46,7 @@
-       continue;
-     }
-
--    final List<String>? dependencies = packageGraph.dependencies[current];
--
--    if (dependencies == null) {
--      throwToolExit('''
--Failed to parse ${packageGraph.file.path}: dependencies for `$current` missing.
--Try running `flutter pub get`''');
--    }
-+    final List<String> dependencies = packageGraph.dependencies[current] ?? <String>[];
-     packageNamesToVisit.addAll(dependencies);
-
-     result[current] = Dependency(
-@@ -89,7 +74,7 @@
-       currentDependency.rootUri,
-       isExclusiveDevDependency: false,
-     );
--    packageNamesToVisit.addAll(packageGraph.dependencies[current]!);
-+    packageNamesToVisit.addAll(packageGraph.dependencies[current] ?? <String>[]);
-   }
-   return result.values.toList();
- }
-@@ -147,6 +132,9 @@
-     final File file = project.packageConfig.fileSystem.file(
-       project.packageConfig.uri.resolve('package_graph.json'),
-     );
-+    if (!file.existsSync()) {
-+      return PackageGraph(file, <String>[], <String, List<String>>{}, <String, List<String>>{});
-+    }
-     try {
-       return PackageGraph.fromJson(file, jsonDecode(file.readAsStringSync()));
-     } on IOException catch (e) {
-
---- a/packages/flutter_tools/lib/src/isolated/native_assets/native_assets.dart
-+++ b/packages/flutter_tools/lib/src/isolated/native_assets/native_assets.dart
-@@ -384,7 +384,12 @@
- }
-
- Future<bool> _nativeBuildRequired(FlutterNativeAssetsBuildRunner buildRunner) async {
--  final List<String> packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  late final List<String> packagesWithNativeAssets;
-+  try {
-+    packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  } catch (error) {
-+    packagesWithNativeAssets = <String>[];
-+  }
-   if (packagesWithNativeAssets.isEmpty) {
-     globals.logger.printTrace(
-       'No packages with native assets. Skipping native assets compilation.',
-@@ -412,7 +417,12 @@
-   FileSystem fileSystem,
-   FlutterNativeAssetsBuildRunner buildRunner,
- ) async {
--  final List<String> packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  late final List<String> packagesWithNativeAssets;
-+  try {
-+    packagesWithNativeAssets = await buildRunner.packagesWithNativeAssets();
-+  } catch (error) {
-+    packagesWithNativeAssets = <String>[];
-+  }
-   if (packagesWithNativeAssets.isEmpty) {
-     globals.logger.printTrace(
-       'No packages with native assets. Skipping native assets compilation.',
