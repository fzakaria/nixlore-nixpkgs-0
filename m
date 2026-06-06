From: "username-generic" <username-generic@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: fix aapt errors in flake environments
Date: Sat, 06 Jun 2026 23:30:36 +0000
Message-ID: <528976.patch.5a9d56c9793a@nixpkgs.nixlore.dev>
In-Reply-To: <528976@nixpkgs.nixlore.dev>
References: <528976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528976/commits/5a9d56c9793a2134c55c0c2b07d4139e51eb24f3
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/flutter.nix |  2 ++
 ...gradle-wrapper-force-provided-binary.patch | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/compilers/flutter/patches/gradle-wrapper-force-provided-binary.patch

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 6011f1523b0f..a32782b11c40 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -18,6 +18,7 @@
   writableTmpDirAsHomeHook,
   installShellFiles,
   flutterTools ? null,
+  aapt,
 }@args:
 
 let
@@ -130,6 +131,7 @@ let
       makeShellWrapper "$out/bin/dart" "$out/bin/flutter" \
         --set-default FLUTTER_ROOT "$out" \
         --set FLUTTER_ALREADY_LOCKED true \
+        --set NIX_AAPT2_BINARY_PATH "${lib.getExe aapt}" \
         --add-flags "--disable-dart-dev --packages='${flutterTools.pubcache}/package_config.json' \$NIX_FLUTTER_TOOLS_VM_OPTIONS $out/bin/cache/flutter_tools.snapshot"
 
       runHook postInstall
diff --git a/pkgs/development/compilers/flutter/patches/gradle-wrapper-force-provided-binary.patch b/pkgs/development/compilers/flutter/patches/gradle-wrapper-force-provided-binary.patch
new file mode 100644
index 000000000000..f863f9eab74f
--- /dev/null
+++ b/pkgs/development/compilers/flutter/patches/gradle-wrapper-force-provided-binary.patch
@@ -0,0 +1,21 @@
+diff --git a/packages/flutter_tools/lib/src/android/gradle.dart b/packages/flutter_tools/lib/src/android/gradle.dart
+index 13a0be4ca25..fd7b0980579 100644
+--- a/packages/flutter_tools/lib/src/android/gradle.dart
++++ b/packages/flutter_tools/lib/src/android/gradle.dart
+@@ -477,6 +477,16 @@ class AndroidGradleBuilder implements AndroidBuilder {
+       return;
+     }
+ 
++    assert(
++      globals.platform.environment['NIX_AAPT2_BINARY_PATH']!.isNotEmpty,
++      'The environment variable NIX_AAPT2_BINARY_PATH is unset!',
++    );
++
++    // Force Gradle to use a custom `aapt2` binary, instead of letting it build its own.
++    options.add(
++      '-Pandroid.aapt2FromMavenOverride=${globals.platform.environment['NIX_AAPT2_BINARY_PATH']}',
++    );
++
+     // Assembly work starts here.
+     final BuildInfo buildInfo = androidBuildInfo.buildInfo;
+     final String assembleTask = isBuildingBundle
