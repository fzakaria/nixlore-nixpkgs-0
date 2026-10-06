From: "w191923" <eymeric.dechelette@worldline.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melos: 8.7.0 -> 8.9.0
Date: Tue, 06 Oct 2026 08:34:56 +0000
Message-ID: <570810.patch.9dfd9e22b78a@nixpkgs.nixlore.dev>
In-Reply-To: <570810@nixpkgs.nixlore.dev>
References: <570810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570810/commits/9dfd9e22b78a7be5f6e00d2cd407a41608ab6c11
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melos/add-generic-main.patch | 16 ++++++++++------
 pkgs/by-name/me/melos/package.nix            |  4 ++--
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/melos/add-generic-main.patch b/pkgs/by-name/me/melos/add-generic-main.patch
index 815f2163e7dc..280aef0e45f5 100644
--- a/pkgs/by-name/me/melos/add-generic-main.patch
+++ b/pkgs/by-name/me/melos/add-generic-main.patch
@@ -1,22 +1,26 @@
 diff --git a/bin/melos.dart b/bin/melos.dart
-index 2476436..ee6adb0 100644
+index 4239dc8..e5b7718 100644
 --- a/packages/melos/bin/melos.dart
 +++ b/packages/melos/bin/melos.dart
-@@ -1,11 +1,74 @@
+@@ -1,14 +1,74 @@
  import 'package:cli_launcher/cli_launcher.dart';
  import 'package:melos/src/command_runner.dart';
-+import 'dart:io';
-+import 'package:yaml/yaml.dart';
-+import 'package:path/path.dart' as path;
- 
+-import 'package:melos/src/sdk_launcher.dart';
+-
 -Future<void> main(List<String> arguments) async => launchExecutable(
 -  arguments,
 -  LaunchConfig(
 -    name: ExecutableName('melos'),
 -    launchFromSelf: false,
 -    entrypoint: melosEntryPoint,
+-    resolveLocalLaunchConfig: (context) =>
+-        resolveLocalLaunchConfig(arguments, context),
 -  ),
 -);
++import 'dart:io';
++import 'package:yaml/yaml.dart';
++import 'package:path/path.dart' as path;
++
 +final ExecutableName executableName = ExecutableName('melos');
 +
 +// Substituted at build time to the package's install location in the
diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
index 0648cf8a91a6..92974f2ffb4f 100644
--- a/pkgs/by-name/me/melos/package.nix
+++ b/pkgs/by-name/me/melos/package.nix
@@ -5,12 +5,12 @@
 }:
 buildDartApplication (finalAttrs: {
   pname = "melos";
-  version = "8.7.0";
+  version = "8.9.0";
   src = fetchFromGitHub {
     owner = "invertase";
     repo = "melos";
     tag = "melos-v${finalAttrs.version}";
-    hash = "sha256-gNWhteR6TdRmnYp2JyQPrWE/wymNnfMMdI9TVBrJ2oU=";
+    hash = "sha256-4G6+oQpMkicUS3h7OR1b8admuqiPM7WqtG1g7kSFEuk=";
   };
 
   patches = [
