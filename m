From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] storebackup: rename from storeBackup, enable structuredAttrs
Date: Thu, 12 Feb 2026 04:17:44 +0000
Message-ID: <489653.patch.d83657c9d039@nixpkgs.nixlore.dev>
In-Reply-To: <489653@nixpkgs.nixlore.dev>
References: <489653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489653/commits/d83657c9d0398cc240d1bf6aa187ff60116e5947
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream package is called storeBackup, so lowercase to fit package naming conventions
other distros call the package storebackup or storeBackup https://repology.org/project/storebackup
---
 .../st/storeBackup/CVE-2020-7040.patch        |  23 ---
 pkgs/by-name/st/storeBackup/package.nix       | 133 ------------------
 .../st/storebackup/CVE-2020-7040.patch        |  23 +++
 pkgs/by-name/st/storebackup/package.nix       | 132 +++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 5 files changed, 156 insertions(+), 156 deletions(-)
 delete mode 100644 pkgs/by-name/st/storeBackup/CVE-2020-7040.patch
 delete mode 100644 pkgs/by-name/st/storeBackup/package.nix
 create mode 100644 pkgs/by-name/st/storebackup/CVE-2020-7040.patch
 create mode 100644 pkgs/by-name/st/storebackup/package.nix

diff --git a/pkgs/by-name/st/storeBackup/CVE-2020-7040.patch b/pkgs/by-name/st/storeBackup/CVE-2020-7040.patch
deleted file mode 100644
index 9b78f9bab95f..000000000000
--- a/pkgs/by-name/st/storeBackup/CVE-2020-7040.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Index: storeBackup/lib/fileDir.pl
-===================================================================
---- storeBackup.orig/lib/fileDir.pl
-+++ storeBackup/lib/fileDir.pl
-@@ -21,7 +21,7 @@
- 
- 
- use Digest::MD5 qw(md5_hex);
--use Fcntl qw(O_RDWR O_CREAT);
-+use Fcntl qw(O_RDWR O_CREAT O_WRONLY O_EXCL);
- use Fcntl ':mode';
- use POSIX;
- use Cwd 'abs_path';
-@@ -482,7 +482,7 @@ sub checkLockFile
- 		  '-str' => ["creating lock file <$lockFile>"]);
- 
-     &::checkDelSymLink($lockFile, $prLog, 0x01);
--    open(FILE, '>', $lockFile) or
-+    sysopen(FILE, $lockFile, O_WRONLY | O_CREAT | O_EXCL) or
- 	$prLog->print('-kind' => 'E',
- 		      '-str' => ["cannot create lock file <$lockFile>"],
- 		      '-exit' => 1);
-
diff --git a/pkgs/by-name/st/storeBackup/package.nix b/pkgs/by-name/st/storeBackup/package.nix
deleted file mode 100644
index 388c59b2302a..000000000000
--- a/pkgs/by-name/st/storeBackup/package.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{
-  lib,
-  stdenv,
-  which,
-  coreutils,
-  perl,
-  fetchurl,
-  makeWrapper,
-  diffutils,
-  writeScriptBin,
-  bzip2,
-}:
-
-# quick usage:
-# storeBackup.pl --sourceDir /home/user --backupDir /tmp/my_backup_destination
-# Its slow the first time because it compresses all files bigger than 1k (default setting)
-# The backup tool is bookkeeping which files got compressed
-
-# btrfs warning: you may run out of hardlinks soon
-
-# known impurity: test cases seem to bu using /tmp/storeBackup.lock ..
-
-let
-  dummyMount = writeScriptBin "mount" "#!${stdenv.shell}";
-in
-
-stdenv.mkDerivation (finalAttrs: {
-
-  version = "3.5.2";
-
-  pname = "store-backup";
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ perl ];
-
-  src = fetchurl {
-    url = "mirror://savannah/storebackup/storeBackup-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Ki1DT2zypFFiiMVd9Y8eSX7T+yr8moWMoALmAexjqWU=";
-  };
-
-  patches = [
-    # https://www.openwall.com/lists/oss-security/2020/01/20/3
-    ./CVE-2020-7040.patch
-  ];
-
-  installPhase = ''
-    mkdir -p $out/scripts
-    mv * $out
-    mv $out/_ATTENTION_ $out/doc
-    mv $out/{correct.sh,cron-storebackup} $out/scripts
-
-    find $out -name "*.pl" | xargs sed -i \
-      -e 's@/bin/pwd@${coreutils}/bin/pwd@' \
-      -e 's@/bin/sync@${coreutils}/bin/sync@' \
-      -e '1 s@/usr/bin/env perl@${perl.withPackages (p: [ p.DBFile ])}/bin/perl@'
-
-    for p in $out/bin/*
-      do wrapProgram "$p" --prefix PATH ":" "${
-        lib.makeBinPath [
-          which
-          bzip2
-        ]
-      }"
-    done
-
-    patchShebangs $out
-    # do a dummy test ensuring this works
-
-    PATH=$PATH:${dummyMount}/bin
-
-    export USER=test
-    export HOME=$(mktemp -d)
-    { # simple sanity test, test backup/restore of simple store paths
-
-      mkdir backup
-
-      backupRestore(){
-        source="$2"
-        echo =========
-        echo RUNNING TEST "$1" source: "$source"
-        mkdir restored
-
-        $out/bin/storeBackup.pl --sourceDir "$source" --backupDir backup
-        latestBackup=backup/default/$(ls -1 backup/default | sort | tail -n 1)
-        $out/bin/storeBackupRecover.pl -b "$latestBackup" -t restored -r /
-        ${diffutils}/bin/diff -r "$source" restored
-
-        # storeBackupCheckSource should return 0
-        $out/bin/storeBackupCheckSource.pl -s "$source" -b "$latestBackup"
-        # storeBackupCheckSource should return not 0 when using different source
-        ! $out/bin/storeBackupCheckSource.pl -s $TMP -b "$latestBackup"
-
-        # storeBackupCheckBackup should return 0
-        $out/bin/storeBackupCheckBackup.pl -c "$latestBackup"
-
-        chmod -R +w restored
-        rm -fr restored
-      }
-
-      testDir=$TMP/testDir
-
-      mkdir $testDir
-      echo X > $testDir/X
-      ln -s ./X $testDir/Y
-
-      backupRestore 'test 1: backup, restore' $testDir
-
-      # test huge blocks, according to docs files bigger than 100MB get split
-      # into pieces
-      dd if=/dev/urandom bs=100M of=block-1 count=1
-      dd if=/dev/urandom bs=100M of=block-2 count=1
-      cat block-1 block-2 > $testDir/block
-      backupRestore 'test 1 with huge block' $testDir
-
-      cat block-2 block-1 > $testDir/block
-      backupRestore 'test 1 with huge block reversed' $testDir
-
-      backupRestore 'test 2: backup, restore' $out
-      backupRestore 'test 3: backup, restore' $out
-      backupRestore 'test 4: backup diffutils to same backup locations, restore' ${diffutils}
-    }
-  '';
-
-  meta = {
-    description = "Backup suite that stores files on other disks";
-    homepage = "https://savannah.nongnu.org/projects/storebackup";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/st/storebackup/CVE-2020-7040.patch b/pkgs/by-name/st/storebackup/CVE-2020-7040.patch
new file mode 100644
index 000000000000..9b78f9bab95f
--- /dev/null
+++ b/pkgs/by-name/st/storebackup/CVE-2020-7040.patch
@@ -0,0 +1,23 @@
+Index: storeBackup/lib/fileDir.pl
+===================================================================
+--- storeBackup.orig/lib/fileDir.pl
++++ storeBackup/lib/fileDir.pl
+@@ -21,7 +21,7 @@
+ 
+ 
+ use Digest::MD5 qw(md5_hex);
+-use Fcntl qw(O_RDWR O_CREAT);
++use Fcntl qw(O_RDWR O_CREAT O_WRONLY O_EXCL);
+ use Fcntl ':mode';
+ use POSIX;
+ use Cwd 'abs_path';
+@@ -482,7 +482,7 @@ sub checkLockFile
+ 		  '-str' => ["creating lock file <$lockFile>"]);
+ 
+     &::checkDelSymLink($lockFile, $prLog, 0x01);
+-    open(FILE, '>', $lockFile) or
++    sysopen(FILE, $lockFile, O_WRONLY | O_CREAT | O_EXCL) or
+ 	$prLog->print('-kind' => 'E',
+ 		      '-str' => ["cannot create lock file <$lockFile>"],
+ 		      '-exit' => 1);
+
diff --git a/pkgs/by-name/st/storebackup/package.nix b/pkgs/by-name/st/storebackup/package.nix
new file mode 100644
index 000000000000..025b26f581a4
--- /dev/null
+++ b/pkgs/by-name/st/storebackup/package.nix
@@ -0,0 +1,132 @@
+{
+  lib,
+  stdenv,
+  which,
+  coreutils,
+  perl,
+  fetchurl,
+  makeWrapper,
+  diffutils,
+  writeScriptBin,
+  bzip2,
+}:
+
+# quick usage:
+# storeBackup.pl --sourceDir /home/user --backupDir /tmp/my_backup_destination
+# Its slow the first time because it compresses all files bigger than 1k (default setting)
+# The backup tool is bookkeeping which files got compressed
+
+# btrfs warning: you may run out of hardlinks soon
+
+# known impurity: test cases seem to bu using /tmp/storeBackup.lock ..
+
+let
+  dummyMount = writeScriptBin "mount" "#!${stdenv.shell}";
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "3.5.2";
+  pname = "storebackup";
+
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ perl ];
+
+  src = fetchurl {
+    url = "mirror://savannah/storebackup/storeBackup-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-Ki1DT2zypFFiiMVd9Y8eSX7T+yr8moWMoALmAexjqWU=";
+  };
+
+  patches = [
+    # https://www.openwall.com/lists/oss-security/2020/01/20/3
+    ./CVE-2020-7040.patch
+  ];
+
+  installPhase = ''
+    mkdir -p $out/scripts
+    mv * $out
+    mv $out/_ATTENTION_ $out/doc
+    mv $out/{correct.sh,cron-storebackup} $out/scripts
+
+    find $out -name "*.pl" | xargs sed -i \
+      -e 's@/bin/pwd@${coreutils}/bin/pwd@' \
+      -e 's@/bin/sync@${coreutils}/bin/sync@' \
+      -e '1 s@/usr/bin/env perl@${perl.withPackages (p: [ p.DBFile ])}/bin/perl@'
+
+    for p in $out/bin/*
+      do wrapProgram "$p" --prefix PATH ":" "${
+        lib.makeBinPath [
+          which
+          bzip2
+        ]
+      }"
+    done
+
+    patchShebangs $out
+    # do a dummy test ensuring this works
+
+    PATH=$PATH:${dummyMount}/bin
+
+    export USER=test
+    export HOME=$(mktemp -d)
+    { # simple sanity test, test backup/restore of simple store paths
+
+      mkdir backup
+
+      backupRestore(){
+        source="$2"
+        echo =========
+        echo RUNNING TEST "$1" source: "$source"
+        mkdir restored
+
+        $out/bin/storeBackup.pl --sourceDir "$source" --backupDir backup
+        latestBackup=backup/default/$(ls -1 backup/default | sort | tail -n 1)
+        $out/bin/storeBackupRecover.pl -b "$latestBackup" -t restored -r /
+        ${diffutils}/bin/diff -r "$source" restored
+
+        # storeBackupCheckSource should return 0
+        $out/bin/storeBackupCheckSource.pl -s "$source" -b "$latestBackup"
+        # storeBackupCheckSource should return not 0 when using different source
+        ! $out/bin/storeBackupCheckSource.pl -s $TMP -b "$latestBackup"
+
+        # storeBackupCheckBackup should return 0
+        $out/bin/storeBackupCheckBackup.pl -c "$latestBackup"
+
+        chmod -R +w restored
+        rm -fr restored
+      }
+
+      testDir=$TMP/testDir
+
+      mkdir $testDir
+      echo X > $testDir/X
+      ln -s ./X $testDir/Y
+
+      backupRestore 'test 1: backup, restore' $testDir
+
+      # test huge blocks, according to docs files bigger than 100MB get split
+      # into pieces
+      dd if=/dev/urandom bs=100M of=block-1 count=1
+      dd if=/dev/urandom bs=100M of=block-2 count=1
+      cat block-1 block-2 > $testDir/block
+      backupRestore 'test 1 with huge block' $testDir
+
+      cat block-2 block-1 > $testDir/block
+      backupRestore 'test 1 with huge block reversed' $testDir
+
+      backupRestore 'test 2: backup, restore' $out
+      backupRestore 'test 3: backup, restore' $out
+      backupRestore 'test 4: backup diffutils to same backup locations, restore' ${diffutils}
+    }
+  '';
+
+  meta = {
+    description = "Backup suite that stores files on other disks";
+    homepage = "https://savannah.nongnu.org/projects/storebackup";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09eb7d582112..3abc17151424 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2123,6 +2123,7 @@ mapAliases {
   steamPackages.steam-fhsenv = throw "'steamPackages.steam-fhsenv' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steam-fhsenv-small = throw "'steamPackages.steam-fhsenv-small' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steamcmd = throw "'steamPackages.steamcmd' has been renamed to/replaced by 'steamcmd'"; # Converted to throw 2025-10-27
+  storeBackup = storebackup; # Added 2026-07-05
   StormLib = throw "'StormLib' has been renamed to/replaced by 'stormlib'"; # Converted to throw 2025-10-27
   strawberry-qt5 = throw "strawberry-qt5 has been replaced by strawberry"; # Converted to throw 2025-07-19
   strawberry-qt6 = throw "strawberry-qt6 has been replaced by strawberry"; # Added 2025-07-19
