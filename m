From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dinish: don't use fetchDotGit, make reproducible
Date: Thu, 04 Jun 2026 23:08:09 +0000
Message-ID: <528161.patch.afd1d3e662bd@nixpkgs.nixlore.dev>
In-Reply-To: <528161@nixpkgs.nixlore.dev>
References: <528161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528161/commits/afd1d3e662bd0a9c05962ce0d4e5c5c9b83e5de9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dinish/package.nix       | 36 ++++++++++++++++--------
 pkgs/by-name/di/dinish/update-version.sh | 31 ++++++++++++++++++++
 2 files changed, 56 insertions(+), 11 deletions(-)
 create mode 100755 pkgs/by-name/di/dinish/update-version.sh

diff --git a/pkgs/by-name/di/dinish/package.nix b/pkgs/by-name/di/dinish/package.nix
index 2954ba42eb7b..3a0c0d83b632 100644
--- a/pkgs/by-name/di/dinish/package.nix
+++ b/pkgs/by-name/di/dinish/package.nix
@@ -3,10 +3,10 @@
   stdenvNoCC,
   fetchFromGitHub,
   installFonts,
-  git,
   nix-update-script,
   python3,
   ttfautohint,
+  replaceVarsWith,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -22,20 +22,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "playbeing";
     repo = "dinish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3kJlE7qCLoCtSZo4s7WgxTnj+H08UbVetGlDzb8xrEw=";
-    leaveDotGit = true;
-    fetchTags = true;
+    hash = "sha256-IoEeSB22rJh2J3EDD4T6uX65PhhnlllKBBKtRHLQP8I=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  postPatch = ''
-    patchShebangs tools
-    substituteInPlace Makefile \
-      --replace-fail 'build: sync_features $(OTFS) $(TTFS) $(WOFFS) $(WOFF2S) docs zips install_ofl' \
-      'build: sync_features $(OTFS) $(TTFS) $(WOFFS) $(WOFF2S) docs'
-  '';
+  # use a vendored version of update-version.sh that is simplified, and doesn't require reading info from .git/
+  # comment is from upstream script for reference
+
+  postPatch =
+    let
+      update-version = replaceVarsWith {
+        src = ./update-version.sh;
+        replacements = {
+          major = lib.versions.major finalAttrs.version;
+          minor = lib.versions.minor finalAttrs.version;
+          # this isn't the hash upstream would use, but we don't want to use fetchDotGit so let's just use a different hash
+          hash = lib.replaceString "sha256-" "" finalAttrs.src.hash;
+        };
+        isExecutable = true;
+      };
+    in
+    ''
+      cp -f ${update-version} tools/update-version.sh
+      patchShebangs tools
+      substituteInPlace Makefile \
+        --replace-fail 'build: sync_features $(OTFS) $(TTFS) $(WOFFS) $(WOFF2S) docs zips install_ofl' \
+        'build: sync_features $(OTFS) $(TTFS) $(WOFFS) $(WOFF2S) docs'
+    '';
 
   preInstall = ''
     rm -r ofl
@@ -47,7 +62,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installFonts
-    git
     (python3.withPackages (
       ps: with ps; [
         fontmake
diff --git a/pkgs/by-name/di/dinish/update-version.sh b/pkgs/by-name/di/dinish/update-version.sh
new file mode 100755
index 000000000000..c971bdae3f28
--- /dev/null
+++ b/pkgs/by-name/di/dinish/update-version.sh
@@ -0,0 +1,31 @@
+#!/bin/sh
+# Update the fontinfo.plist for all fonts:
+#   Version major/minor is set to the version from the git tag, e.g. v2.006
+#
+#   openTypeNameVersion is set to Version: tag; git-hash-release
+#   (e.g., Version: v2.006; git-1a2b3c4d-release) for releases built from
+#   the git tag, or to Version: tag; git-hash+revs-mods-dev for dev
+#   builds, e.g., Version 2.006; git-3ccbb4c+36-13-dev .
+#   The +36 indicates that this build is 36 commits ahead of 2.006.
+#   The -13 indicates that there are uncommitted changes to 13
+#   files, and that the build is not reproducable.
+#
+#   openTypeHeadCreated is set to the build date and time.
+
+major="@major@"
+minor="@minor@"
+hash="@hash@"
+status="release"
+
+version=$(printf "%d.%03d" $major $minor)
+versionstr="Version $version; git-$hash-$status"
+now=$(date -u -d "@$SOURCE_DATE_EPOCH" +'%Y/%m/%d %H:%M:%S')
+
+for ufo in sources/DINish*/DINish*.ufo; do
+  sed -i \
+    -e "\|versionMajor|,+1s|>[0-9]*<|>$major<|" \
+    -e "\|versionMinor|,+1s|>[0-9]*<|>$minor<|" \
+    -e "\|openTypeHeadCreated|,+1s|>[0-9].*<|>$now<|" \
+    -e "\|openTypeNameVersion|,+1s|>Version [^<]*<|>$versionstr<|" \
+    "$ufo/fontinfo.plist"
+done
