From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meson: 1.12.0 -> 1.12.1
Date: Tue, 22 Sep 2026 23:05:59 +0000
Message-ID: <566033.patch.45d94985cd94@nixpkgs.nixlore.dev>
In-Reply-To: <566033@nixpkgs.nixlore.dev>
References: <566033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566033/commits/45d94985cd942a0f3bffe3213beab362b010f827
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mesonbuild/meson/compare/1.12.0...1.12.1
https://github.com/mesonbuild/meson/milestone/139
---
 pkgs/by-name/me/meson/004-gir-fallback-path.patch | 12 ++++++------
 pkgs/by-name/me/meson/package.nix                 |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meson/004-gir-fallback-path.patch b/pkgs/by-name/me/meson/004-gir-fallback-path.patch
index e6d740265277..f158bdce4872 100644
--- a/pkgs/by-name/me/meson/004-gir-fallback-path.patch
+++ b/pkgs/by-name/me/meson/004-gir-fallback-path.patch
@@ -1,9 +1,9 @@
 diff --git a/mesonbuild/modules/gnome.py b/mesonbuild/modules/gnome.py
-index 1c6952df7..9466a0b7d 100644
+index 7be632517b..683818b64c 100644
 --- a/mesonbuild/modules/gnome.py
 +++ b/mesonbuild/modules/gnome.py
-@@ -923,6 +923,16 @@ class GnomeModule(ExtensionModule):
-         if fatal_warnings:
+@@ -1264,6 +1264,16 @@
+         if kwargs['fatal_warnings']:
              scan_command.append('--warn-error')
 
 +        if len(set(girtarget.get_custom_install_dir()[0] for girtarget in girtargets if girtarget.get_custom_install_dir())) > 1:
@@ -16,6 +16,6 @@ index 1c6952df7..9466a0b7d 100644
 +        if fallback_libpath is not None and isinstance(fallback_libpath, str) and len(fallback_libpath) > 0 and fallback_libpath[0] == "/":
 +            scan_command += ['--fallback-library-path=' + fallback_libpath]
 +
-         generated_files = [f for f in libsources if isinstance(f, (GeneratedList, CustomTarget, CustomTargetIndex))]
- 
-         scan_target = self._make_gir_target(state, girfile, scan_command, generated_files, depends, kwargs)
+         generated_files: list[build.GeneratedTypes] = []
+         depend_files: list[mesonlib.File] = []
+         for f in libsources:
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index f0d0dd59e535..f472a97583b4 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -17,7 +17,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meson";
-  version = "1.12.0";
+  version = "1.12.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "mesonbuild";
     repo = "meson";
     tag = finalAttrs.version;
-    hash = "sha256-lnuySM7aCojPU9bQI7LPKgod8otFa+Spo9yIDFbOJVs=";
+    hash = "sha256-cQphgkEWNpjjs7DuV5+6KGDhsmQ4x09cH+FU0lfoB0Y=";
   };
 
   patches = [
