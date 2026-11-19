From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearlever: 3.4.7 -> 4.6.2
Date: Thu, 19 Nov 2026 14:35:11 +0000
Message-ID: <590484.patch.f33c6c122edb@nixpkgs.nixlore.dev>
In-Reply-To: <590484@nixpkgs.nixlore.dev>
References: <590484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590484/commits/f33c6c122edb78a8957b510c3f7c27a6690f7d45
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 doc/release-notes/rl-2611.section.md  |  2 ++
 pkgs/by-name/ge/gearlever/package.nix | 16 ++++++----------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 413730c46548..ab7ab60604f1 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -427,6 +427,8 @@
   Support of i686-linux (using GTK3) has also been added.
   Subsequently `factor-lang-0_99` to `factor-lang-0_101` have been marked for removal in the next release, as they receive no updates from upstream.
 
+- `gearlever` has been updated to 4.x.x featuring a new FTP update system and a new update UI. See the [changelog](https://gearlever.mijorus.it/changelog) for more information.
+
 - `buildPythonPackage` and `buildPythonApplication` now uses `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
   - The `disabled` argument automatically converts to `meta.problems.unsupportedPython` with the default message.
   - Overriding the `disabled` argument or the `passthru.disabled` attribute is deprecated.
diff --git a/pkgs/by-name/ge/gearlever/package.nix b/pkgs/by-name/ge/gearlever/package.nix
index 77e9260d5e9f..d32bc1902f5e 100644
--- a/pkgs/by-name/ge/gearlever/package.nix
+++ b/pkgs/by-name/ge/gearlever/package.nix
@@ -2,7 +2,6 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  stdenv,
   meson,
   ninja,
   pkg-config,
@@ -11,6 +10,7 @@
   desktop-file-utils,
   libadwaita,
   file,
+  procps,
   _7zz,
   which,
   appimage-run,
@@ -23,14 +23,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gearlever";
-  version = "3.4.7";
+  version = "4.6.2";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "mijorus";
     repo = "gearlever";
     tag = finalAttrs.version;
-    hash = "sha256-GW1jCZIr9oMAny7QKPkuYJxhGKDWxvoRviqr8q7GtdM=";
+    hash = "sha256-OeQd7ksozppCHlREWn546TjHsgz2H/Azd65E1FtS9ZE=";
   };
 
   postPatch =
@@ -44,13 +44,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     + ''
       substituteInPlace src/providers/AppImageProvider.py \
         --replace-fail "gtk-launch" "gtk4-launch"
-    ''
-    # We don't have `arch` in coreutils, so just return a string in advance
-    + ''
-      substituteInPlace src/AppDetails.py \
-        --replace-fail "sandbox_sh(['arch'])" '"${stdenv.hostPlatform.uname.processor}"'
-      substituteInPlace src/models/UpdateManager.py \
-        --replace-fail "terminal.sandbox_sh(['arch'])" '"${stdenv.hostPlatform.uname.processor}"'
     '';
 
   nativeBuildInputs = [
@@ -69,6 +62,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     dbus-python
     pyxdg
     requests
+    ftputil
+    desktop-entry-lib
   ];
 
   dontWrapGApps = true;
@@ -83,6 +78,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ":"
     (lib.makeBinPath [
       file
+      procps # ps
       _7zz # 7zz
       which
       appimage-run
