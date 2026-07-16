From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melos: fix melos failing outside a workspace
Date: Thu, 16 Jul 2026 02:41:44 +0000
Message-ID: <542444.patch.63753f74808d@nixpkgs.nixlore.dev>
In-Reply-To: <542444@nixpkgs.nixlore.dev>
References: <542444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542444/commits/63753f74808d7b1d0807072e6c059a6cd443fc86
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Clause sonnet 5 High
---
 pkgs/by-name/me/melos/add-generic-main.patch | 34 +++++++++++---------
 pkgs/by-name/me/melos/package.nix            |  2 ++
 2 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/me/melos/add-generic-main.patch b/pkgs/by-name/me/melos/add-generic-main.patch
index 8e90ac427171..815f2163e7dc 100644
--- a/pkgs/by-name/me/melos/add-generic-main.patch
+++ b/pkgs/by-name/me/melos/add-generic-main.patch
@@ -1,8 +1,8 @@
 diff --git a/bin/melos.dart b/bin/melos.dart
-index 2476436..bd79fad 100644
+index 2476436..ee6adb0 100644
 --- a/packages/melos/bin/melos.dart
 +++ b/packages/melos/bin/melos.dart
-@@ -1,11 +1,72 @@
+@@ -1,11 +1,74 @@
  import 'package:cli_launcher/cli_launcher.dart';
  import 'package:melos/src/command_runner.dart';
 +import 'dart:io';
@@ -19,31 +19,29 @@ index 2476436..bd79fad 100644
 -);
 +final ExecutableName executableName = ExecutableName('melos');
 +
-+Future<void> main(List<String> arguments) async {
-+  final workspaceRoot = _findLocalInstallation(Directory.current);
++// Substituted at build time to the package's install location in the
++// nix store (see preBuild in package.nix).
++const _globalPackageRoot = '__NIX_MELOS_PACKAGE_ROOT__';
 +
-+  if (workspaceRoot == null) {
-+    print("Error: Could not find your work  ");
-+    return;
-+  }
++Future<void> main(List<String> arguments) async {
++  final localInstallation = _findLocalInstallation(Directory.current);
 +
-+  melosEntryPoint(
++  await melosEntryPoint(
 +    arguments,
 +    LaunchContext(
 +      directory: Directory.current,
-+      localInstallation: ExecutableInstallation(
++      globalInstallation: ExecutableInstallation(
 +        name: executableName,
 +        isSelf: false,
-+        packageRoot: workspaceRoot,
++        packageRoot: Directory(_globalPackageRoot),
 +      ),
++      localInstallation: localInstallation,
 +    ),
 +  );
 +}
 +
 +// Stolen then simplified from https://github.com/blaugold/cli_launcher/blob/dcdf11c42b77ddc8e38e7e2445c8cff9b55658ec/lib/cli_launcher.dart#L249
-+Directory? _findLocalInstallation(
-+  Directory start,
-+) {
++ExecutableInstallation? _findLocalInstallation(Directory start) {
 +  if (path.equals(start.path, start.parent.path)) {
 +    return null;
 +  }
@@ -72,12 +70,16 @@ index 2476436..bd79fad 100644
 +
 +    final isSelf = name == executableName.package;
 +
-+    if ((isSelf) ||
++    if (isSelf ||
 +        (dependencies != null &&
 +            dependencies.containsKey(executableName.package)) ||
 +        (devDependencies != null &&
 +            devDependencies.containsKey(executableName.package))) {
-+      return start;
++      return ExecutableInstallation(
++        name: executableName,
++        isSelf: isSelf,
++        packageRoot: start,
++      );
 +    }
 +  }
 +
diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 8335bd112b58..dddc41cefcb5 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -27,6 +27,8 @@ buildDartApplication (finalAttrs: {
       --replace-fail "final melosPackageFileUri = await Isolate.resolvePackageUri(melosPackageUri);" "return \"$out\";"
     substituteInPlace packages/melos/lib/src/common/utils.dart \
       --replace-fail "return p.normalize('\''${melosPackageFileUri!.toFilePath()}/../..');" " "
+    substituteInPlace packages/melos/bin/melos.dart \
+      --replace-fail "__NIX_MELOS_PACKAGE_ROOT__" "$out"
     mkdir --parents $out
     cp --recursive packages/melos/templates $out/
   '';
