From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dyalog: replace dyalogscript.patch with substituteInPlace, add updateScript
Date: Mon, 16 Nov 2026 13:01:16 +0000
Message-ID: <589001.patch.901675b0a094@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001/commits/901675b0a094aad944f0c0043f09a667c3b7fd9b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch rewrote a line that hardcodes /opt/mdyalog/20.0, so it could
not apply to any other major version. Key the replacement on
shortVersion instead.

nixpkgs-update could not update dyalog: its generic version rewriter
does not support multiple hashes. The update script reads the newest
Linux release from the Dyalog download zone and updates both
per-system hashes.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dy/dyalog/dyalogscript.patch | 22 ----------------------
 pkgs/by-name/dy/dyalog/package.nix        |  8 ++++----
 pkgs/by-name/dy/dyalog/update.sh          | 16 ++++++++++++++++
 3 files changed, 20 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/dy/dyalog/dyalogscript.patch
 create mode 100755 pkgs/by-name/dy/dyalog/update.sh

diff --git a/pkgs/by-name/dy/dyalog/dyalogscript.patch b/pkgs/by-name/dy/dyalog/dyalogscript.patch
deleted file mode 100644
index 092d69027af9..000000000000
--- a/pkgs/by-name/dy/dyalog/dyalogscript.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/scriptbin/dyalogscript b/scriptbin/dyalogscript
-index c99912738ec2..adeda1fe964e 100755
---- a/scriptbin/dyalogscript
-+++ b/scriptbin/dyalogscript
-@@ -2,7 +2,7 @@
- #set -x
- ## DO NOT CHANGE THIS FILE
- 
--INSTALLDIR="/opt/mdyalog/20.0/64/unicode"
-+INSTALLDIR="@installdir@"
- EXE="dyalog"
- 
- ARGS=""
-@@ -46,7 +46,7 @@ fi
- #	OPTS="$OPTS RIDE_INIT=$RIDE_INIT"
- #fi
- 
--: ${SCRIPTDIR:=$INSTALLDIR}
-+SCRIPTDIR="@scriptdir@"
- export LD_LIBRARY_PATH=${SCRIPTDIR}:${LD_LIBRARY_PATH}					
- 
- eval "${SCRIPTDIR}/${EXE}" APLKEYS=\"$INSTALLDIR/aplkeys\" APLTRANS=\"$INSTALLDIR/apltrans\" ${APLT} ${APLK} $OPTS -script \"$SCRIPT\" "$ARGS"
diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index fcd8ac944c60..7803a4f1ca1a 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
       };
     };
 
+  passthru.updateScript = ./update.sh;
+
   src =
     assert !acceptLicense -> throw licenseDisclaimer;
     assert htmlRendererSupport && isAarch -> throw htmlRendererNotOnAarch;
@@ -99,8 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceRoot=$sourceRoot/opt/mdyalog/${finalAttrs.shortVersion}/64/unicode
   '';
 
-  patches = [ ./dyalogscript.patch ];
-
   nativeBuildInputs = [
     autoPatchelfHook
     dpkg
@@ -168,8 +168,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 scriptbin/dyalogscript $out/bin/dyalogscript
     substituteInPlace $out/bin/dyalogscript \
-        --subst-var-by installdir ${dyalogHome} \
-        --subst-var-by scriptdir $out/bin
+        --replace-fail 'INSTALLDIR="/opt/mdyalog/${finalAttrs.shortVersion}/64/unicode"' "INSTALLDIR=\"${dyalogHome}\"" \
+        --replace-fail ': ''${SCRIPTDIR:=$INSTALLDIR}' "SCRIPTDIR=\"$out/bin\""
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/dy/dyalog/update.sh b/pkgs/by-name/dy/dyalog/update.sh
new file mode 100755
index 000000000000..1f7c2baf2878
--- /dev/null
+++ b/pkgs/by-name/dy/dyalog/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep coreutils common-updater-scripts
+
+set -euo pipefail
+
+# The download zone lists every supported release, newest major included.
+version=$(
+  curl -fsSL 'https://www.dyalog.com/download-zone.htm?p=download' |
+    grep -oE 'linux_64_[0-9]+\.[0-9]+\.[0-9]+_unicode\.x86_64\.deb' |
+    grep -oE '[0-9]+\.[0-9]+\.[0-9]+' |
+    sort -uV |
+    tail -n1
+)
+
+update-source-version dyalog "$version" --source-key=sources.x86_64-linux
+update-source-version dyalog "$version" --source-key=sources.aarch64-linux --ignore-same-version
