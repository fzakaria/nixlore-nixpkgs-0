From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] godot3-mono: remove version from hardcodeGlueVersion.patch
Date: Tue, 08 Sep 2026 19:40:49 +0000
Message-ID: <561397.patch.1e80fd3093db@nixpkgs.nixlore.dev>
In-Reply-To: <561397@nixpkgs.nixlore.dev>
References: <561397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561397/commits/1e80fd3093db1d3f0d05a627ee4f21dbcb24572f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simplifies the updateScript.

(cherry picked from commit 039dc9aef99970e9e4e2f84a07379973e1795814)
---
 pkgs/development/tools/godot/3/mono/glue.nix  |  8 +++----
 .../hardcodeGlueVersion.patch                 | 22 +++++++++++++++++++
 .../hardcodeGlueVersion_3.6.2.patch           | 22 -------------------
 .../tools/godot/3/mono/update-glue-version.sh | 12 ++++------
 4 files changed, 29 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
 delete mode 100644 pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.2.patch

diff --git a/pkgs/development/tools/godot/3/mono/glue.nix b/pkgs/development/tools/godot/3/mono/glue.nix
index e4dfc2a9fdd6..6be707dfc5d7 100644
--- a/pkgs/development/tools/godot/3/mono/glue.nix
+++ b/pkgs/development/tools/godot/3/mono/glue.nix
@@ -44,17 +44,15 @@
           # official glue version by building from the official source.
           #
           # To address this, we are patching the python script with a hard-coded glue version number. This
-          # patch file needs to be updated for every new version of godot, so to enforce this, the godot
-          # version is baked in to the file name, causing the build to fail until the patch is updated.
+          # patch file needs to be updated for every new version of godot.
           #
           # The correct glue version number for a given godot version is obtained by running the official
           # build of that version of godot with the --generate-mono-glue flag. This generates the mono
           # glue files.  One of those files, mono_glue.gen.cpp, has a function called get_cs_glue_version()
           # which contains a hard-coded number.  This is the glue version to put in the patch file.
           #
-          # For convenience, the accompanying update-glue-version.sh script automates this work. Run it by
-          # passing the godot version as an argument, e.g. "3.5.2".
-          "/gen_cs_glue_version.py/hardcodeGlueVersion_${self.version}.patch"
+          # For convenience, the accompanying update-glue-version.sh script automates this work.
+          "/gen_cs_glue_version.py/hardcodeGlueVersion.patch"
         ];
 
       outputs = [ "out" ];
diff --git a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
new file mode 100644
index 000000000000..1fc353e7cea3
--- /dev/null
+++ b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
@@ -0,0 +1,22 @@
+diff --git a/modules/mono/build_scripts/gen_cs_glue_version.py b/modules/mono/build_scripts/gen_cs_glue_version.py
+index 98bbb4d9be..5189f2551b 100644
+--- a/modules/mono/build_scripts/gen_cs_glue_version.py
++++ b/modules/mono/build_scripts/gen_cs_glue_version.py
+@@ -1,16 +1,5 @@
+ def generate_header(solution_dir, version_header_dst):
+-    import os
+-
+-    latest_mtime = 0
+-    for root, dirs, files in os.walk(solution_dir, topdown=True):
+-        dirs[:] = [d for d in dirs if d not in ["Generated"]]  # Ignored generated files
+-        files = [f for f in files if f.endswith(".cs")]
+-        for file in files:
+-            filepath = os.path.join(root, file)
+-            mtime = os.path.getmtime(filepath)
+-            latest_mtime = mtime if mtime > latest_mtime else latest_mtime
+-
+-    glue_version = int(latest_mtime)  # The latest modified time will do for now
++    glue_version = 1761170065
+ 
+     with open(version_header_dst, "w") as version_header:
+         version_header.write("/* THIS FILE IS GENERATED DO NOT EDIT */\n")
diff --git a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.2.patch b/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.2.patch
deleted file mode 100644
index 1fc353e7cea3..000000000000
--- a/pkgs/development/tools/godot/3/mono/patches/gen_cs_glue_version.py/hardcodeGlueVersion_3.6.2.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/modules/mono/build_scripts/gen_cs_glue_version.py b/modules/mono/build_scripts/gen_cs_glue_version.py
-index 98bbb4d9be..5189f2551b 100644
---- a/modules/mono/build_scripts/gen_cs_glue_version.py
-+++ b/modules/mono/build_scripts/gen_cs_glue_version.py
-@@ -1,16 +1,5 @@
- def generate_header(solution_dir, version_header_dst):
--    import os
--
--    latest_mtime = 0
--    for root, dirs, files in os.walk(solution_dir, topdown=True):
--        dirs[:] = [d for d in dirs if d not in ["Generated"]]  # Ignored generated files
--        files = [f for f in files if f.endswith(".cs")]
--        for file in files:
--            filepath = os.path.join(root, file)
--            mtime = os.path.getmtime(filepath)
--            latest_mtime = mtime if mtime > latest_mtime else latest_mtime
--
--    glue_version = int(latest_mtime)  # The latest modified time will do for now
-+    glue_version = 1761170065
- 
-     with open(version_header_dst, "w") as version_header:
-         version_header.write("/* THIS FILE IS GENERATED DO NOT EDIT */\n")
diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
index 9bb5b56e8519..43ab7b185193 100755
--- a/pkgs/development/tools/godot/3/mono/update-glue-version.sh
+++ b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
@@ -4,7 +4,7 @@
 
 # This script updates the hard-coded glue_version in:
 #
-#    patches/gen_cs_glue_version.py/hardcodeGlueVersionFor{version}.patch
+#    patches/gen_cs_glue_version.py/hardcodeGlueVersionFor.patch
 #
 # It does so by pulling it from the official build.
 
@@ -33,13 +33,9 @@ patch-godot-bin "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-
 # Extract the glue version.
 glueversion=$(grep -Po '(?<=get_cs_glue_version\(\) \{ return )[0-9]+(?=; \})' "$gluedir"/mono_glue.gen.cpp)
 
-patchdir="$(dirname "${BASH_SOURCE[0]}")"/patches/gen_cs_glue_version.py/
-patchprefix=hardcodeGlueVersion_
-newpatchname=$patchprefix$gdversion.patch
+patch="$(dirname "${BASH_SOURCE[0]}")"/patches/gen_cs_glue_version.py/hardcodeGlueVersion.patch
 
 # Update the patch with the obtained glue version.
-sed -i "s/^+    glue_version = [0-9]\+$/+    glue_version = $glueversion/" $patchdir/$patchprefix*.patch
+sed -i "s/^+    glue_version = [0-9]\+$/+    glue_version = $glueversion/" "$patch"
 
-mv $patchdir/$patchprefix*.patch $patchdir/$patchprefix$gdversion.patch
-
-echo "Updated $patchdir/$patchprefix$gdversion.patch with glue_version: $glueversion"
+echo "Updated $patch with glue_version: $glueversion"
