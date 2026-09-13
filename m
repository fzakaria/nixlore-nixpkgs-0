From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/39] doc: update release notes for build{Dart,Flutter}Application and chapter on dart
Date: Sun, 13 Sep 2026 16:10:31 +0000
Message-ID: <562933.patch.ec9d7fc20dc6@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/ec9d7fc20dc6593b784b7b430652cc2ee73f6563
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/dart.section.md | 2 +-
 doc/release-notes/rl-2705.section.md     | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
index 7c210ac1e4c6..464193623178 100644
--- a/doc/languages-frameworks/dart.section.md
+++ b/doc/languages-frameworks/dart.section.md
@@ -92,7 +92,7 @@ Run the following commands in the source directory to configure Dart appropriate
 Do not use `pub` after doing so; it will download the dependencies itself and overwrite these changes.
 
 ```bash
-cp --no-preserve=all "$pubspecLockFilePath" pubspec.lock
+printf "%s" "$pubspecLockFile" > pubspec.lock
 mkdir -p .dart_tool && cp --no-preserve=all "$packageConfig" .dart_tool/package_config.json
 ```
 
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index a8dc2aa2a676..824474d9a0d7 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -24,6 +24,9 @@
 
   See the [upstream changelog](https://github.com/aws/NitroTPM-Tools/blob/v2.0.0/CHANGELOG.md) for details.
 
+- `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
+  The `extraWrapProgramArgs` argument now expects a list rather than a string.
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
