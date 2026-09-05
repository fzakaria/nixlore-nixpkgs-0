From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] peazip: keep system backends when configuration is incomplete
Date: Sat, 05 Sep 2026 11:49:07 +0000
Message-ID: <560192.patch.d58ac0fbc356@nixpkgs.nixlore.dev>
In-Reply-To: <560192@nixpkgs.nixlore.dev>
References: <560192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192/commits/d58ac0fbc3568d1f432c1913da0e4b46d1d1ed7c
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the existing HSYSBIN policy during default initialization, before a
partial configuration can abort loading. Nixpkgs forces HSYSBIN=2, so lock
the backend selector unconditionally alongside the initial policy.

Exercise fresh and truncated configurations with ZIP, 7z and Zstandard
extraction using the existing backend tools and compare the output bytes.

Related to #554615

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pe/peazip/package.nix            | 53 +++++++++++++++++++
 .../pe/peazip/system-backend-default.patch    | 21 ++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/pe/peazip/system-backend-default.patch

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 9d689f46d949..cfd0a848a490 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -34,6 +34,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/peazip-sources";
 
+  # The upstream Pascal source uses CRLF line endings.
+  prePatch = ''
+    sed -i 's/\r$//' dev/peach.pas
+  '';
+
+  patches = [ ./system-backend-default.patch ];
+
   postPatch = ''
     # set it to use compression programs from $PATH
     substituteInPlace dev/peach.pas --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"
@@ -123,6 +130,52 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
+  passthru.tests.system-backends =
+    runCommand "peazip-system-backends"
+      {
+        nativeBuildInputs = [
+          _7zz
+          zstd
+        ];
+        peazip = finalAttrs.finalPackage;
+      }
+      ''
+        mkdir fixtures
+        echo 'PeaZip system-backend regression' > fixtures/marker.txt
+        (cd fixtures; 7zz a archive.zip marker.txt; 7zz a archive.7z marker.txt)
+        zstd -q -o fixtures/marker.txt.zst fixtures/marker.txt
+
+        unset DISPLAY
+        export QT_QPA_PLATFORM=offscreen
+        for configuration in fresh truncated; do
+          for archive in archive.zip archive.7z marker.txt.zst; do
+            caseDir="$PWD/$configuration-$archive"
+            mkdir -p "$caseDir"
+            cp "fixtures/$archive" "$caseDir/"
+            export XDG_CONFIG_HOME="$caseDir/config"
+            export XDG_CACHE_HOME="$caseDir/cache"
+            export XDG_DATA_HOME="$caseDir/data"
+            export XDG_RUNTIME_DIR="$caseDir/runtime"
+            mkdir -m 700 "$XDG_CONFIG_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME" "$XDG_RUNTIME_DIR"
+            config="$XDG_CONFIG_HOME/peazip/conf.txt"
+            if [ "$configuration" = truncated ]; then
+              mkdir "$XDG_CONFIG_HOME/peazip"
+              sed '/^\[use system 7z\]$/,$d' seed-conf.txt > "$config"
+            fi
+            timeout --kill-after=1 20 "$peazip/bin/peazip" \
+              -ext2newfolder_ "$caseDir/$archive" > "$caseDir/application.log" 2>&1
+            test "$(find "$caseDir" -name marker.txt -type f | wc -l)" = 1
+            cmp fixtures/marker.txt "$(find "$caseDir" -name marker.txt -type f)"
+            if [ ! -f seed-conf.txt ]; then
+              grep -Fx '[use system 7z]' "$config"
+              cp "$config" seed-conf.txt
+            fi
+            echo "$configuration $archive passed"
+          done
+        done
+        touch $out
+      '';
+
   meta = {
     description = "File and archive manager";
     longDescription = ''
diff --git a/pkgs/by-name/pe/peazip/system-backend-default.patch b/pkgs/by-name/pe/peazip/system-backend-default.patch
new file mode 100644
index 000000000000..6408244ade8f
--- /dev/null
+++ b/pkgs/by-name/pe/peazip/system-backend-default.patch
@@ -0,0 +1,21 @@
+Apply Nix's system-backend policy before reading the configuration.
+
+An incomplete configuration can fail before readconf_defaults applies
+HSYSBIN, leaving all compression backends in application-relative mode.
+Nixpkgs sets HSYSBIN=2, so initialize the policy and disable its selector
+unconditionally together with the other defaults.
+
+--- a/dev/peach.pas
++++ b/dev/peach.pas
+@@ -23443,7 +23443,10 @@
+ forceconvert:=0;
+ nativedrag:=1;
+ autosync:=1;
+-sys7zlin:=0;
++sys7zlin:=HSYSBIN;
++FormPeach.LabelSysBin.enabled:=false;
++FormPeach.ComboBoxSysbin.enabled:=false;
++FormPeach.ComboBoxSysbin.ItemIndex:=HSYSBIN;
+ ignorepathdd:=0;
+ level_brotli:=3;
+ level_rar:=3;
