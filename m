From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/34] gogUnpackHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:29 +0000
Message-ID: <425903.patch.f04123a1c80b@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/f04123a1c80bbe716187bab7cbcbd847e087fc7b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/gog-unpack.sh | 11 -----------
 pkgs/by-name/go/gogUnpackHook/gog-unpack.sh  | 11 +++++++++++
 pkgs/by-name/go/gogUnpackHook/package.nix    | 12 ++++++++++++
 pkgs/top-level/all-packages.nix              |  8 --------
 4 files changed, 23 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/gog-unpack.sh
 create mode 100644 pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
 create mode 100644 pkgs/by-name/go/gogUnpackHook/package.nix

diff --git a/pkgs/build-support/setup-hooks/gog-unpack.sh b/pkgs/build-support/setup-hooks/gog-unpack.sh
deleted file mode 100644
index 559b543fadfc..000000000000
--- a/pkgs/build-support/setup-hooks/gog-unpack.sh
+++ /dev/null
@@ -1,11 +0,0 @@
-unpackPhase="unpackGog"
-
-unpackGog() {
-    runHook preUnpackGog
-
-    innoextract --silent --extract --exclude-temp "${src}"
-
-    find . -depth -print -execdir rename -f 'y/A-Z/a-z/' '{}' \;
-
-    runHook postUnpackGog
-}
diff --git a/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh b/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
new file mode 100644
index 000000000000..559b543fadfc
--- /dev/null
+++ b/pkgs/by-name/go/gogUnpackHook/gog-unpack.sh
@@ -0,0 +1,11 @@
+unpackPhase="unpackGog"
+
+unpackGog() {
+    runHook preUnpackGog
+
+    innoextract --silent --extract --exclude-temp "${src}"
+
+    find . -depth -print -execdir rename -f 'y/A-Z/a-z/' '{}' \;
+
+    runHook postUnpackGog
+}
diff --git a/pkgs/by-name/go/gogUnpackHook/package.nix b/pkgs/by-name/go/gogUnpackHook/package.nix
new file mode 100644
index 000000000000..ba17db3f5c81
--- /dev/null
+++ b/pkgs/by-name/go/gogUnpackHook/package.nix
@@ -0,0 +1,12 @@
+{
+  makeSetupHook,
+  innoextract,
+  file-rename,
+}:
+makeSetupHook {
+  name = "gog-unpack-hook";
+  propagatedBuildInputs = [
+    innoextract
+    file-rename
+  ];
+} ./gog-unpack.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a37afb1332f..588ef4cce244 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -267,14 +267,6 @@ with pkgs;
   # ValueError: ZIP does not support timestamps before 1980
   ensureNewerSourcesForZipFilesHook = ensureNewerSourcesHook { year = "1980"; };
 
-  gogUnpackHook = makeSetupHook {
-    name = "gog-unpack-hook";
-    propagatedBuildInputs = [
-      innoextract
-      file-rename
-    ];
-  } ../build-support/setup-hooks/gog-unpack.sh;
-
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   buildFHSEnv = buildFHSEnvBubblewrap;
