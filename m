From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icalendar: 7.3.0 -> 7.3.2
Date: Thu, 03 Dec 2026 23:43:05 +0000
Message-ID: <597263.patch.2dc71fc9ed7f@nixpkgs.nixlore.dev>
In-Reply-To: <597263@nixpkgs.nixlore.dev>
References: <597263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597263/commits/2dc71fc9ed7ffb72f2d9a70b62706ac529b8e96a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Astra)
---
 doc/release-notes/rl-2705.section.md             |  3 +++
 .../python-modules/icalendar/default.nix         | 16 +++++++++++-----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..58bbf1e06fe8 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -49,6 +49,9 @@
 - The default Android NDK version has been raised to 30, and the default SDK version to 37.
   NDK 27 has been removed, as it is end‐of‐life.
 
+- `python3Packages.icalendar` 7.3.2 parses strings passed to `Component.from_ical()` as calendar data. To read a file, pass a `pathlib.Path` object.
+  See the [upstream changelog](https://github.com/PyCalendar/icalendar/blob/v7.3.2/CHANGES.rst#731-2026-11-20).
+
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
index dde20d6c29b7..8de894795688 100644
--- a/pkgs/development/python-modules/icalendar/default.nix
+++ b/pkgs/development/python-modules/icalendar/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
+  gitUpdater,
   pyprojectVersionPatchHook,
   pythonOlder,
   hatch-vcs,
@@ -16,21 +17,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "icalendar";
-  version = "7.3.0";
+  version = "7.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "collective";
+    owner = "PyCalendar";
     repo = "icalendar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SrQ5Bfb3ZyUyYYvT9FkUs6pAwx9WGL+DdWTAn1N0RrA=";
+    hash = "sha256-6fvSrE1P4wMT8eJH5I7rcE3P7tGlBVNHaYwfvCPEJ6c=";
   };
 
   patches = [
-    # https://github.com/collective/icalendar/pull/1661
+    # https://github.com/PyCalendar/icalendar/pull/1661
     (fetchpatch2 {
       name = "warn-on-cached-tzid-guess.patch";
-      url = "https://github.com/collective/icalendar/commit/0213619845d5ff2525de409d70dd40c0fe1d5f1f.patch?full_index=1";
+      url = "https://github.com/PyCalendar/icalendar/commit/0213619845d5ff2525de409d70dd40c0fe1d5f1f.patch?full_index=1";
       hash = "sha256-dkzQp3nsKqdDR2sACe8imYvJyNVJzBfFXpE4gXv5oiY=";
     })
   ];
@@ -68,6 +69,11 @@ buildPythonPackage (finalAttrs: {
 
   enabledTestPaths = [ "src/icalendar" ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+    allowedVersions = "^[0-9.]+$";
+  };
+
   meta = {
     description = "Parser/generator of iCalendar files";
     homepage = "https://github.com/collective/icalendar";
