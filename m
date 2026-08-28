From: "Connor Alecks" <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: update aarch64 patch
Date: Fri, 28 Aug 2026 18:58:33 +0000
Message-ID: <557473.patch.aacf53291b26@nixpkgs.nixlore.dev>
In-Reply-To: <557473@nixpkgs.nixlore.dev>
References: <557473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557473/commits/aacf53291b26ed627b02862f4dbe41cbd9c92c39
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plezy/16k-font-workaround.patch        | 35 -------------------
 pkgs/by-name/pl/plezy/aarch64-linux.patch     | 35 +++++++++++++++++++
 pkgs/by-name/pl/plezy/package.nix             | 13 +++----
 3 files changed, 40 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/pl/plezy/16k-font-workaround.patch
 create mode 100644 pkgs/by-name/pl/plezy/aarch64-linux.patch

diff --git a/pkgs/by-name/pl/plezy/16k-font-workaround.patch b/pkgs/by-name/pl/plezy/16k-font-workaround.patch
deleted file mode 100644
index 7a1c34c2b5b2..000000000000
--- a/pkgs/by-name/pl/plezy/16k-font-workaround.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/lib/theme/mono_theme.dart b/lib/theme/mono_theme.dart
-index b423b4c6..04834360 100644
---- a/lib/theme/mono_theme.dart
-+++ b/lib/theme/mono_theme.dart
-@@ -42,7 +42,7 @@ ThemeData monoTheme({required bool dark, bool oled = false}) {
-   );
- 
-   final base = ThemeData(
--    useMaterial3: true,
-+    useMaterial3: true, fontFamily: 'NotoSans',
-     brightness: isDark ? Brightness.dark : Brightness.light,
-     colorScheme: ColorScheme(
-       brightness: isDark ? Brightness.dark : Brightness.light,
-@@ -85,7 +85,7 @@ ThemeData monoTheme({required bool dark, bool oled = false}) {
-       titleTextStyle: TextStyle(color: c.text, fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: -0.2),
-     ),
-     textTheme: Typography.englishLike2021
--        .apply(bodyColor: c.text, displayColor: c.text)
-+        .apply(fontFamily: 'NotoSans', bodyColor: c.text, displayColor: c.text)
-         .copyWith(
-           displayLarge: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: -0.5),
-           titleMedium: const TextStyle(fontWeight: FontWeight.w600),
-diff --git a/pubspec.yaml b/pubspec.yaml
-index 8de9f2e3..5b6f1f14 100644
---- a/pubspec.yaml
-+++ b/pubspec.yaml
-@@ -142,3 +142,8 @@ flutter:
-     - assets/shaders/anime4k/
-     - assets/player_icons/
-     - assets/rating_icons/
-+
-+  fonts:
-+    - family: NotoSans
-+      fonts:
-+        - asset: assets/fonts/NotoSans.ttc
diff --git a/pkgs/by-name/pl/plezy/aarch64-linux.patch b/pkgs/by-name/pl/plezy/aarch64-linux.patch
new file mode 100644
index 000000000000..1a6f1f72319d
--- /dev/null
+++ b/pkgs/by-name/pl/plezy/aarch64-linux.patch
@@ -0,0 +1,35 @@
+diff --git a/lib/theme/mono_theme.dart b/lib/theme/mono_theme.dart
+index 5b87737c..3873fe84 100644
+--- a/lib/theme/mono_theme.dart
++++ b/lib/theme/mono_theme.dart
+@@ -61,7 +61,7 @@ ThemeData _buildMonoTheme({required bool dark, required bool oled, required Targ
+ 
+   final base = ThemeData(
+     platform: platform,
+-    useMaterial3: true,
++    useMaterial3: true, fontFamily: 'NotoSans',
+     brightness: isDark ? Brightness.dark : Brightness.light,
+     colorScheme: ColorScheme(
+       brightness: isDark ? Brightness.dark : Brightness.light,
+@@ -108,7 +108,7 @@ ThemeData _buildMonoTheme({required bool dark, required bool oled, required Targ
+       titleTextStyle: TextStyle(color: c.text, fontSize: 18, fontWeight: .w700, letterSpacing: -0.2),
+     ),
+     textTheme: Typography.englishLike2021
+-        .apply(bodyColor: c.text, displayColor: c.text)
++        .apply(fontFamily: 'NotoSans', bodyColor: c.text, displayColor: c.text)
+         .copyWith(
+           displayLarge: const TextStyle(fontWeight: .w700, letterSpacing: -0.5),
+           titleMedium: const TextStyle(fontWeight: .w600),
+diff --git a/pubspec.yaml b/pubspec.yaml
+index 68f20256..419cc1d6 100644
+--- a/pubspec.yaml
++++ b/pubspec.yaml
+@@ -152,3 +152,8 @@ flutter:
+     - assets/shaders/anime4k/
+     - assets/player_icons/
+     - assets/rating_icons/
++
++  fonts:
++    - family: NotoSans
++      fonts:
++        - asset: assets/fonts/NotoSans.ttc
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 2600a13374c3..827438be3edb 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -22,9 +22,7 @@
   makeBinaryWrapper,
   runCommand,
   noto-fonts-cjk-sans ? null,
-  use16kPagesizeWorkaround ? false,
 }:
-
 let
   pname = "plezy";
   version = "2.17.0";
@@ -72,8 +70,8 @@ let
 
     gitHashes = lib.importJSON ./git-hashes.json;
 
-    patches = lib.optionals use16kPagesizeWorkaround [
-      ./16k-font-workaround.patch
+    patches = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+      ./aarch64-linux.patch
     ];
 
     nativeBuildInputs = [
@@ -104,10 +102,9 @@ let
         --replace-fail "URL https://github.com/simdutf/simdutf/releases/download/v6.4.2/singleheader.zip" \
                        "URL file://${simdutf}"
     ''
-    + lib.optionalString use16kPagesizeWorkaround ''
-      # Opt-in workaround for invisible text on aarch64-linux systems with 16K page size kernels
-      # (e.g. Asahi Linux). Text was invisible; bundling the font as a Dart asset fixed it,
-      # likely related to libflutter_linux_gtk.so being compiled with 4K page alignment only.
+    + lib.optionalString (stdenv.hostPlatform.system == "aarch64-linux") ''
+      # Opt-in workaround for invisible text on aarch64-linux systems. Text was invisible; bundling the font as a Dart asset fixed it,
+      # unknown why.
       install -Dm644 ${noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc assets/fonts/NotoSans.ttc
     '';
 
