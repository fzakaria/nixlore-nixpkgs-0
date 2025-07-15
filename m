From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] msmtp: migrate to by-name
Date: Tue, 15 Jul 2025 07:30:53 +0000
Message-ID: <425312.patch.30ad5fbf9da8@nixpkgs.nixlore.dev>
In-Reply-To: <425312@nixpkgs.nixlore.dev>
References: <425312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425312/commits/30ad5fbf9da82a598dd69529b4fbdc599c0bc47c
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/msmtp/default.nix | 165 ------------------
 .../msmtp/msmtpq-remove-binary-check.patch    |  13 --
 .../msmtp/msmtpq-systemd-logging.patch        |  41 -----
 .../ms/msmtp/msmtpq-remove-binary-check.patch |  13 ++
 .../ms/msmtp/msmtpq-systemd-logging.patch     |  41 +++++
 pkgs/by-name/ms/msmtp/package.nix             | 165 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 219 insertions(+), 223 deletions(-)
 delete mode 100644 pkgs/applications/networking/msmtp/default.nix
 delete mode 100644 pkgs/applications/networking/msmtp/msmtpq-remove-binary-check.patch
 delete mode 100644 pkgs/applications/networking/msmtp/msmtpq-systemd-logging.patch
 create mode 100644 pkgs/by-name/ms/msmtp/msmtpq-remove-binary-check.patch
 create mode 100644 pkgs/by-name/ms/msmtp/msmtpq-systemd-logging.patch
 create mode 100644 pkgs/by-name/ms/msmtp/package.nix

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
deleted file mode 100644
index 60946106d0dd..000000000000
--- a/pkgs/applications/networking/msmtp/default.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-{
-  resholve,
-  stdenv,
-  symlinkJoin,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  bash,
-  coreutils,
-  gnugrep,
-  gnutls,
-  gsasl,
-  libidn2,
-  netcat-gnu,
-  texinfo,
-  which,
-  withKeyring ? true,
-  libsecret,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
-  withScripts ? true,
-  gitUpdater,
-  binlore,
-  msmtp,
-}:
-
-let
-  inherit (lib) getBin getExe optionals;
-
-  version = "1.8.26";
-
-  src = fetchFromGitHub {
-    owner = "marlam";
-    repo = "msmtp";
-    rev = "msmtp-${version}";
-    hash = "sha256-MV3fzjjyr7qZw/BbKgsSObX+cxDDivI+0ZlulrPFiWM=";
-  };
-
-  meta = with lib; {
-    description = "Simple and easy to use SMTP client with excellent sendmail compatibility";
-    homepage = "https://marlam.de/msmtp/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = platforms.unix;
-    mainProgram = "msmtp";
-  };
-
-  binaries = stdenv.mkDerivation {
-    pname = "msmtp-binaries";
-    inherit version src meta;
-
-    configureFlags = [
-      "--sysconfdir=/etc"
-      "--with-libgsasl"
-    ] ++ optionals stdenv.hostPlatform.isDarwin [ "--with-macosx-keyring" ];
-
-    buildInputs = [
-      gnutls
-      gsasl
-      libidn2
-    ] ++ optionals withKeyring [ libsecret ];
-
-    nativeBuildInputs = [
-      autoreconfHook
-      pkg-config
-      texinfo
-    ];
-
-    enableParallelBuilding = true;
-
-    postInstall = ''
-      install -Dm444 -t $out/share/doc/msmtp doc/*.example
-      ln -s msmtp $out/bin/sendmail
-    '';
-  };
-
-  scripts = resholve.mkDerivation {
-    pname = "msmtp-scripts";
-    inherit version src meta;
-
-    patches = [
-      ./msmtpq-remove-binary-check.patch
-      ./msmtpq-systemd-logging.patch
-    ];
-
-    postPatch = ''
-      substituteInPlace scripts/msmtpq/msmtpq \
-        --replace @journal@ ${if withSystemd then "Y" else "N"}
-    '';
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
-
-      install -Dm555 -t $out/bin                     scripts/msmtpq/msmtp*
-      install -Dm444 -t $out/share/doc/msmtp/scripts scripts/msmtpq/README*
-      install -Dm444 -t $out/share/doc/msmtp/scripts scripts/{find_alias,msmtpqueue,set_sendmail}/*
-
-      if grep --quiet -E '@.+@' $out/bin/*; then
-        echo "Unsubstituted variables found. Aborting!"
-        grep -E '@.+@' $out/bin/*
-        exit 1
-      fi
-
-      runHook postInstall
-    '';
-
-    solutions = {
-      msmtpq = {
-        scripts = [ "bin/msmtpq" ];
-        interpreter = getExe bash;
-        inputs = [
-          binaries
-          coreutils
-          gnugrep
-          netcat-gnu
-          which
-        ] ++ optionals withSystemd [ systemd ];
-        execer =
-          [
-            "cannot:${getBin binaries}/bin/msmtp"
-            "cannot:${getBin netcat-gnu}/bin/nc"
-          ]
-          ++ optionals withSystemd [
-            "cannot:${getBin systemd}/bin/systemd-cat"
-          ];
-        fix."$MSMTP" = [ "msmtp" ];
-        fake.external = [ "ping" ] ++ optionals (!withSystemd) [ "systemd-cat" ];
-        keep.source = [ "~/.msmtpqrc" ];
-      };
-
-      msmtp-queue = {
-        scripts = [ "bin/msmtp-queue" ];
-        interpreter = getExe bash;
-        inputs = [ "${placeholder "out"}/bin" ];
-        execer = [ "cannot:${placeholder "out"}/bin/msmtpq" ];
-      };
-    };
-  };
-
-in
-if withScripts then
-  symlinkJoin {
-    name = "msmtp-${version}";
-    inherit version meta;
-    paths = [
-      binaries
-      scripts
-    ];
-    passthru = {
-      inherit binaries scripts src;
-      # msmtpq forwards most of its arguments to msmtp [1].
-      #
-      # [1]: <https://github.com/marlam/msmtp/blob/msmtp-1.8.26/scripts/msmtpq/msmtpq#L301>
-      binlore.out = binlore.synthesize msmtp ''
-        wrapper bin/msmtpq bin/msmtp
-      '';
-      updateScript = gitUpdater { rev-prefix = "msmtp-"; };
-    };
-  }
-else
-  binaries
diff --git a/pkgs/applications/networking/msmtp/msmtpq-remove-binary-check.patch b/pkgs/applications/networking/msmtp/msmtpq-remove-binary-check.patch
deleted file mode 100644
index 045f71c22a9f..000000000000
--- a/pkgs/applications/networking/msmtp/msmtpq-remove-binary-check.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/scripts/msmtpq/msmtpq b/scripts/msmtpq/msmtpq
-index bcb384e..9622e47 100755
---- a/scripts/msmtpq/msmtpq
-+++ b/scripts/msmtpq/msmtpq
-@@ -60,8 +60,6 @@ err() { dsp '' "$@" '' ; exit 1 ; }
- ##   export the location of the msmtp executable before running this script  (no quotes !!)
- ##   e.g. ( export MSMTP=/path/to/msmtp )
- MSMTP="${MSMTP:-msmtp}"
--"$MSMTP" --version >/dev/null 2>&1 || \
--  log_later -e 1 "msmtpq : can't run the msmtp executable [ $MSMTP ]"   # if not found - complain ; quit
- ##
- ## set the queue var to the location of the msmtp queue directory
- ##   if the queue dir doesn't yet exist, create it (0700)
diff --git a/pkgs/applications/networking/msmtp/msmtpq-systemd-logging.patch b/pkgs/applications/networking/msmtp/msmtpq-systemd-logging.patch
deleted file mode 100644
index a9db3e645808..000000000000
--- a/pkgs/applications/networking/msmtp/msmtpq-systemd-logging.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-diff --git a/scripts/msmtpq/msmtpq b/scripts/msmtpq/msmtpq
-index bcb384e..dbaf1b5 100755
---- a/scripts/msmtpq/msmtpq
-+++ b/scripts/msmtpq/msmtpq
-@@ -92,6 +92,8 @@ if [ ! -v MSMTPQ_LOG ] ; then
-   fi
- fi
- [ -d "$(dirname "$MSMTPQ_LOG")" ] || mkdir -p "$(dirname "$MSMTPQ_LOG")"
-+
-+JOURNAL=@journal@
- ## ======================================================================================
- 
- ## msmtpq can use the following environment variables :
-@@ -144,6 +146,7 @@ on_exit() {                          # unlock the queue on exit if the lock was
- ## display msg to user, as well
- ##
- log() {
-+  local NAME=msmtpq
-   local ARG RC PFX
-   PFX="$('date' +'%Y %d %b %H:%M:%S')"
-                                      # time stamp prefix - "2008 13 Mar 03:59:45 "
-@@ -161,10 +164,19 @@ log() {
-     done
-   fi
- 
-+  if [ "$JOURNAL" = "Y" ]; then
-+    for ARG; do
-+      [ -n "$ARG" ] &&
-+        echo "$ARG" | systemd-cat -t "$NAME" -p info
-+    done
-+  fi
-+
-   if [ -n "$RC" ] ; then             # an error ; leave w/error return
-     [ -n "$LKD" ] && lock_queue -u   # unlock here (if locked)
-     [ -n "$MSMTPQ_LOG" ] && \
-       echo "    exit code = $RC" >> "$MSMTPQ_LOG" # logging ok ; send exit code to log
-+    [ "$JOURNAL" = "Y" ] && \
-+      echo "exit code= $RC" | systemd-cat -t "$NAME" -p emerg
-     exit "$RC"                       # exit w/return code
-   fi
- }
diff --git a/pkgs/by-name/ms/msmtp/msmtpq-remove-binary-check.patch b/pkgs/by-name/ms/msmtp/msmtpq-remove-binary-check.patch
new file mode 100644
index 000000000000..045f71c22a9f
--- /dev/null
+++ b/pkgs/by-name/ms/msmtp/msmtpq-remove-binary-check.patch
@@ -0,0 +1,13 @@
+diff --git a/scripts/msmtpq/msmtpq b/scripts/msmtpq/msmtpq
+index bcb384e..9622e47 100755
+--- a/scripts/msmtpq/msmtpq
++++ b/scripts/msmtpq/msmtpq
+@@ -60,8 +60,6 @@ err() { dsp '' "$@" '' ; exit 1 ; }
+ ##   export the location of the msmtp executable before running this script  (no quotes !!)
+ ##   e.g. ( export MSMTP=/path/to/msmtp )
+ MSMTP="${MSMTP:-msmtp}"
+-"$MSMTP" --version >/dev/null 2>&1 || \
+-  log_later -e 1 "msmtpq : can't run the msmtp executable [ $MSMTP ]"   # if not found - complain ; quit
+ ##
+ ## set the queue var to the location of the msmtp queue directory
+ ##   if the queue dir doesn't yet exist, create it (0700)
diff --git a/pkgs/by-name/ms/msmtp/msmtpq-systemd-logging.patch b/pkgs/by-name/ms/msmtp/msmtpq-systemd-logging.patch
new file mode 100644
index 000000000000..a9db3e645808
--- /dev/null
+++ b/pkgs/by-name/ms/msmtp/msmtpq-systemd-logging.patch
@@ -0,0 +1,41 @@
+diff --git a/scripts/msmtpq/msmtpq b/scripts/msmtpq/msmtpq
+index bcb384e..dbaf1b5 100755
+--- a/scripts/msmtpq/msmtpq
++++ b/scripts/msmtpq/msmtpq
+@@ -92,6 +92,8 @@ if [ ! -v MSMTPQ_LOG ] ; then
+   fi
+ fi
+ [ -d "$(dirname "$MSMTPQ_LOG")" ] || mkdir -p "$(dirname "$MSMTPQ_LOG")"
++
++JOURNAL=@journal@
+ ## ======================================================================================
+ 
+ ## msmtpq can use the following environment variables :
+@@ -144,6 +146,7 @@ on_exit() {                          # unlock the queue on exit if the lock was
+ ## display msg to user, as well
+ ##
+ log() {
++  local NAME=msmtpq
+   local ARG RC PFX
+   PFX="$('date' +'%Y %d %b %H:%M:%S')"
+                                      # time stamp prefix - "2008 13 Mar 03:59:45 "
+@@ -161,10 +164,19 @@ log() {
+     done
+   fi
+ 
++  if [ "$JOURNAL" = "Y" ]; then
++    for ARG; do
++      [ -n "$ARG" ] &&
++        echo "$ARG" | systemd-cat -t "$NAME" -p info
++    done
++  fi
++
+   if [ -n "$RC" ] ; then             # an error ; leave w/error return
+     [ -n "$LKD" ] && lock_queue -u   # unlock here (if locked)
+     [ -n "$MSMTPQ_LOG" ] && \
+       echo "    exit code = $RC" >> "$MSMTPQ_LOG" # logging ok ; send exit code to log
++    [ "$JOURNAL" = "Y" ] && \
++      echo "exit code= $RC" | systemd-cat -t "$NAME" -p emerg
+     exit "$RC"                       # exit w/return code
+   fi
+ }
diff --git a/pkgs/by-name/ms/msmtp/package.nix b/pkgs/by-name/ms/msmtp/package.nix
new file mode 100644
index 000000000000..e2de1f2fe68d
--- /dev/null
+++ b/pkgs/by-name/ms/msmtp/package.nix
@@ -0,0 +1,165 @@
+{
+  resholve,
+  stdenv,
+  symlinkJoin,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook269,
+  pkg-config,
+  bash,
+  coreutils,
+  gnugrep,
+  gnutls,
+  gsasl,
+  libidn2,
+  netcat-gnu,
+  texinfo,
+  which,
+  withKeyring ? true,
+  libsecret,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  withScripts ? true,
+  gitUpdater,
+  binlore,
+  msmtp,
+}:
+
+let
+  inherit (lib) getBin getExe optionals;
+
+  version = "1.8.26";
+
+  src = fetchFromGitHub {
+    owner = "marlam";
+    repo = "msmtp";
+    rev = "msmtp-${version}";
+    hash = "sha256-MV3fzjjyr7qZw/BbKgsSObX+cxDDivI+0ZlulrPFiWM=";
+  };
+
+  meta = with lib; {
+    description = "Simple and easy to use SMTP client with excellent sendmail compatibility";
+    homepage = "https://marlam.de/msmtp/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = platforms.unix;
+    mainProgram = "msmtp";
+  };
+
+  binaries = stdenv.mkDerivation {
+    pname = "msmtp-binaries";
+    inherit version src meta;
+
+    configureFlags = [
+      "--sysconfdir=/etc"
+      "--with-libgsasl"
+    ] ++ optionals stdenv.hostPlatform.isDarwin [ "--with-macosx-keyring" ];
+
+    buildInputs = [
+      gnutls
+      gsasl
+      libidn2
+    ] ++ optionals withKeyring [ libsecret ];
+
+    nativeBuildInputs = [
+      autoreconfHook269
+      pkg-config
+      texinfo
+    ];
+
+    enableParallelBuilding = true;
+
+    postInstall = ''
+      install -Dm444 -t $out/share/doc/msmtp doc/*.example
+      ln -s msmtp $out/bin/sendmail
+    '';
+  };
+
+  scripts = resholve.mkDerivation {
+    pname = "msmtp-scripts";
+    inherit version src meta;
+
+    patches = [
+      ./msmtpq-remove-binary-check.patch
+      ./msmtpq-systemd-logging.patch
+    ];
+
+    postPatch = ''
+      substituteInPlace scripts/msmtpq/msmtpq \
+        --replace @journal@ ${if withSystemd then "Y" else "N"}
+    '';
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm555 -t $out/bin                     scripts/msmtpq/msmtp*
+      install -Dm444 -t $out/share/doc/msmtp/scripts scripts/msmtpq/README*
+      install -Dm444 -t $out/share/doc/msmtp/scripts scripts/{find_alias,msmtpqueue,set_sendmail}/*
+
+      if grep --quiet -E '@.+@' $out/bin/*; then
+        echo "Unsubstituted variables found. Aborting!"
+        grep -E '@.+@' $out/bin/*
+        exit 1
+      fi
+
+      runHook postInstall
+    '';
+
+    solutions = {
+      msmtpq = {
+        scripts = [ "bin/msmtpq" ];
+        interpreter = getExe bash;
+        inputs = [
+          binaries
+          coreutils
+          gnugrep
+          netcat-gnu
+          which
+        ] ++ optionals withSystemd [ systemd ];
+        execer =
+          [
+            "cannot:${getBin binaries}/bin/msmtp"
+            "cannot:${getBin netcat-gnu}/bin/nc"
+          ]
+          ++ optionals withSystemd [
+            "cannot:${getBin systemd}/bin/systemd-cat"
+          ];
+        fix."$MSMTP" = [ "msmtp" ];
+        fake.external = [ "ping" ] ++ optionals (!withSystemd) [ "systemd-cat" ];
+        keep.source = [ "~/.msmtpqrc" ];
+      };
+
+      msmtp-queue = {
+        scripts = [ "bin/msmtp-queue" ];
+        interpreter = getExe bash;
+        inputs = [ "${placeholder "out"}/bin" ];
+        execer = [ "cannot:${placeholder "out"}/bin/msmtpq" ];
+      };
+    };
+  };
+
+in
+if withScripts then
+  symlinkJoin {
+    name = "msmtp-${version}";
+    inherit version meta;
+    paths = [
+      binaries
+      scripts
+    ];
+    passthru = {
+      inherit binaries scripts src;
+      # msmtpq forwards most of its arguments to msmtp [1].
+      #
+      # [1]: <https://github.com/marlam/msmtp/blob/msmtp-1.8.26/scripts/msmtpq/msmtpq#L301>
+      binlore.out = binlore.synthesize msmtp ''
+        wrapper bin/msmtpq bin/msmtp
+      '';
+      updateScript = gitUpdater { rev-prefix = "msmtp-"; };
+    };
+  }
+else
+  binaries
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f6cde488533..2d89e07134d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13308,10 +13308,6 @@ with pkgs;
 
   taxi-cli = with python3Packages; toPythonApplication taxi;
 
-  msmtp = callPackage ../applications/networking/msmtp {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
-
   imapfilter = callPackage ../applications/networking/mailreaders/imapfilter.nix {
     lua = lua5;
   };
