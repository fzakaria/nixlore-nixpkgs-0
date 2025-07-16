From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] stripJavaArchivesHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:27 +0000
Message-ID: <425903.patch.6ac185f7bbdd@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/6ac185f7bbdd1537a758b86303f82331550e519e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/strip-java-archives.sh           | 16 ----------------
 .../by-name/st/stripJavaArchivesHook/package.nix |  6 ++++++
 .../stripJavaArchivesHook/strip-java-archives.sh | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                  |  5 -----
 4 files changed, 22 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/strip-java-archives.sh
 create mode 100644 pkgs/by-name/st/stripJavaArchivesHook/package.nix
 create mode 100644 pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh

diff --git a/pkgs/build-support/setup-hooks/strip-java-archives.sh b/pkgs/build-support/setup-hooks/strip-java-archives.sh
deleted file mode 100644
index 22322468f76d..000000000000
--- a/pkgs/build-support/setup-hooks/strip-java-archives.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-# This setup hook makes the fixup phase to repack all java archives in a
-# deterministic fashion. The most important change being done is the resetting
-# of the modification times of the archive entries
-
-fixupOutputHooks+=('stripJavaArchivesIn $prefix')
-
-stripJavaArchivesIn() {
-    local dir="$1"
-    echo "stripping java archives in $dir"
-    find $dir -type f -regextype posix-egrep -regex ".*\.(jar|war|hpi|apk)$" -print0 |
-    while IFS= read -rd '' f; do
-        echo "stripping java archive $f"
-        strip-nondeterminism --type jar "$f"
-    done
-}
-
diff --git a/pkgs/by-name/st/stripJavaArchivesHook/package.nix b/pkgs/by-name/st/stripJavaArchivesHook/package.nix
new file mode 100644
index 000000000000..96db7d00f9f5
--- /dev/null
+++ b/pkgs/by-name/st/stripJavaArchivesHook/package.nix
@@ -0,0 +1,6 @@
+{ makeSetupHook, strip-nondeterminism }:
+
+makeSetupHook {
+  name = "strip-java-archives-hook";
+  propagatedBuildInputs = [ strip-nondeterminism ];
+} ./strip-java-archives.sh
diff --git a/pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh b/pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh
new file mode 100644
index 000000000000..22322468f76d
--- /dev/null
+++ b/pkgs/by-name/st/stripJavaArchivesHook/strip-java-archives.sh
@@ -0,0 +1,16 @@
+# This setup hook makes the fixup phase to repack all java archives in a
+# deterministic fashion. The most important change being done is the resetting
+# of the modification times of the archive entries
+
+fixupOutputHooks+=('stripJavaArchivesIn $prefix')
+
+stripJavaArchivesIn() {
+    local dir="$1"
+    echo "stripping java archives in $dir"
+    find $dir -type f -regextype posix-egrep -regex ".*\.(jar|war|hpi|apk)$" -print0 |
+    while IFS= read -rd '' f; do
+        echo "stripping java archive $f"
+        strip-nondeterminism --type jar "$f"
+    done
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6386b892362..76e109759eb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -220,11 +220,6 @@ with pkgs;
 
   appimageupdate-qt = appimageupdate.override { withQtUI = true; };
 
-  stripJavaArchivesHook = makeSetupHook {
-    name = "strip-java-archives-hook";
-    propagatedBuildInputs = [ strip-nondeterminism ];
-  } ../build-support/setup-hooks/strip-java-archives.sh;
-
   ensureNewerSourcesHook =
     { year }:
     makeSetupHook
