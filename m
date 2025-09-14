From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSenv: replace nix string interpolation with bash script
Date: Sun, 14 Sep 2025 10:34:37 +0000
Message-ID: <442877.patch.14f79caabbd0@nixpkgs.nixlore.dev>
In-Reply-To: <442877@nixpkgs.nixlore.dev>
References: <442877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442877/commits/14f79caabbd0cf7b57a4ba0fc942f65f8bb73b01
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash script being used to generate the bubblewrap command has been
generated using a big (100+ line) nix string interpolation.
At that scale its more sane to use a bash script and load the required
parameters using `__structuredAttrs`.
---
 .../build-fhsenv-bubblewrap/default.nix       |  60 ++++--
 .../build-fhsenv-bubblewrap/wrapper.nix       | 184 ------------------
 .../build-fhsenv-bubblewrap/wrapper.sh        | 145 ++++++++++++++
 3 files changed, 188 insertions(+), 201 deletions(-)
 delete mode 100644 pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix
 create mode 100644 pkgs/build-support/build-fhsenv-bubblewrap/wrapper.sh

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 2d8023c160ca..94c6563398e3 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -47,10 +47,14 @@ lib.customisation.extendMkDerivation {
       privateTmp ? false,
       chdirToPwd ? true,
       dieWithParent ? true,
+      multiArch ? false, # Whether to include 32bit packages
       ...
     }@args:
     let
-      buildFHSEnv = callPackage ./buildFHSEnv.nix { };
+      # `targetPkgs` and `multiPkgs` are functions that are not present in the
+      # attribute set of the derivation which is why `overrideAttrs` does not work
+      # here and `override` is needed here
+      buildFHSEnv = lib.makeOverridable (callPackage ./buildFHSEnv.nix { });
 
       fhsenv = buildFHSEnv (
         lib.attrsets.removeAttrs args [
@@ -152,26 +156,46 @@ lib.customisation.extendMkDerivation {
           exec ${run} "$@"
         '';
 
-      bwrapCmd = import ./wrapper.nix {
-        #outside dependencies
-        inherit
+      # "use of glibc_multi is only supported on x86_64-linux"
+      isMultiBuild = multiArch && stdenv.system == "x86_64-linux";
+
+      bin = stdenvNoCC.mkDerivation {
+        name = "${name}-bwrap";
+
+        src = ./wrapper.sh;
+        dontUnpack = true;
+        dontConfigure = true;
+        dontFixup = true;
+        dontCheck = true;
+
+        buildPhase = ''
+          mkdir -p $out
+          cp .attrs.sh $out/.attrs.sh
+          echo "#!$builder" >> $out/wrapper.sh
+          echo "source $out/.attrs.sh" >> $out/wrapper.sh
+          cat $src >> $out/wrapper.sh
+          chmod +x $out/wrapper.sh
+        '';
+
+        buildInputs = [
           bubblewrap
           coreutils
           glibc
-          lib
-          ;
+        ]
+        ++ lib.optionals isMultiBuild [ pkgsHostTarget.pkgsi686Linux.glibc ];
+
+        __structuredAttrs = true;
 
-        # The splicing code does not handle `pkgsi686Linux` well, so we have to be
-        # explicit about which package set it's coming from.
-        inherit (pkgsHostTarget) pkgsi686Linux;
+        #pass buildInputs in a easier to access way
+        inherit bubblewrap coreutils glibc;
+        ia32Glibc = if isMultiBuild then pkgsHostTarget.pkgsi686Linux.glibc else "";
 
-        #internal deps
+        # internal arguments
         inherit
           privateTmp
           extraPreBwrapCmds
           fhsenv
           etcBindEntries
-          realInit
           chdirToPwd
           unshareUser
           unshareIpc
@@ -181,14 +205,13 @@ lib.customisation.extendMkDerivation {
           unshareCgroup
           dieWithParent
           runScript
+          isMultiBuild
           extraBwrapArgs
           containerInit
           ;
-
+        realInit = realInit runScript;
+        initArgs = ''$@'';
       };
-      bin = writeShellScript "${name}-bwrap" (bwrapCmd {
-        initArgs = ''"$@"'';
-      });
       # we don't know which have been supplied, and want to avoid defaulting missing attrs to null.
       nameAttrs = lib.filterAttrs (
         key: value:
@@ -200,9 +223,11 @@ lib.customisation.extendMkDerivation {
       ) args;
     in
     {
+      inherit bin;
+
       buildPhase = ''
         mkdir -p $out/bin
-        ln -s ${bin} $out/bin/${executableName}
+        ln -s $bin/wrapper.sh $out/bin/${executableName}
 
         ${extraInstallCommands}
       '';
@@ -214,10 +239,11 @@ lib.customisation.extendMkDerivation {
       dontConfigure = true;
 
       passthru = passthru // {
+        #is this actually useable?
         env =
           runCommandLocal "${name}-shell-env"
             {
-              shellHook = bwrapCmd { };
+              shellHook = bin.overrideAttrs { initArgs = ""; };
             }
             ''
               echo >&2 ""
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix b/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix
deleted file mode 100644
index 515e4f8b1771..000000000000
--- a/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.nix
+++ /dev/null
@@ -1,184 +0,0 @@
-{
-  bubblewrap,
-  coreutils,
-  glibc,
-  pkgsi686Linux,
-  lib,
-  privateTmp,
-  extraPreBwrapCmds,
-  fhsenv,
-  realInit,
-  etcBindEntries,
-  chdirToPwd,
-  unshareUser,
-  unshareIpc,
-  unsharePid,
-  unshareNet,
-  unshareUts,
-  unshareCgroup,
-  dieWithParent,
-  runScript,
-  extraBwrapArgs,
-  containerInit,
-}:
-let
-  inherit (lib)
-    optionalString
-    escapeShellArgs
-    concatStringsSep
-    concatLines
-    filter
-    splitString
-    ;
-  indentLines = str: concatLines (map (s: "  " + s) (filter (s: s != "") (splitString "\n" str)));
-in
-{
-  initArgs ? "",
-}:
-''
-  ignored=(/nix /dev /proc /etc ${optionalString privateTmp "/tmp"})
-  ro_mounts=()
-  symlinks=()
-  etc_ignored=()
-
-  ${extraPreBwrapCmds}
-
-  # loop through all entries of root in the fhs environment, except its /etc.
-  for i in ${fhsenv}/*; do
-    path="/''${i##*/}"
-    if [[ $path == '/etc' ]]; then
-      :
-    elif [[ -L $i ]]; then
-      symlinks+=(--symlink "$(${coreutils}/bin/readlink "$i")" "$path")
-      ignored+=("$path")
-    else
-      ro_mounts+=(--ro-bind "$i" "$path")
-      ignored+=("$path")
-    fi
-  done
-
-  # loop through the entries of /etc in the fhs environment.
-  if [[ -d ${fhsenv}/etc ]]; then
-    for i in ${fhsenv}/etc/*; do
-      path="/''${i##*/}"
-      # NOTE: we're binding /etc/fonts and /etc/ssl/certs from the host so we
-      # don't want to override it with a path from the FHS environment.
-      if [[ $path == '/fonts' || $path == '/ssl' ]]; then
-        continue
-      fi
-      if [[ -L $i ]]; then
-        symlinks+=(--symlink "$i" "/etc$path")
-      else
-        ro_mounts+=(--ro-bind "$i" "/etc$path")
-      fi
-      etc_ignored+=("/etc$path")
-    done
-  fi
-
-  # propagate /etc from the actual host if nested
-  if [[ -e /.host-etc ]]; then
-    ro_mounts+=(--ro-bind /.host-etc /.host-etc)
-  else
-    ro_mounts+=(--ro-bind /etc /.host-etc)
-  fi
-
-  # link selected etc entries from the actual root
-  for i in ${escapeShellArgs etcBindEntries}; do
-    if [[ "''${etc_ignored[@]}" =~ "$i" ]]; then
-      continue
-    fi
-    if [[ -e $i ]]; then
-      symlinks+=(--symlink "/.host-etc/''${i#/etc/}" "$i")
-    fi
-  done
-
-  declare -a auto_mounts
-  # loop through all directories in the root
-  for dir in /*; do
-    # if it is a directory and it is not ignored
-    if [[ -d "$dir" ]] && [[ ! "''${ignored[@]}" =~ "$dir" ]]; then
-      # add it to the mount list
-      auto_mounts+=(--bind "$dir" "$dir")
-    fi
-  done
-
-  declare -a x11_args
-  # Always mount a tmpfs on /tmp/.X11-unix
-  # Rationale: https://github.com/flatpak/flatpak/blob/be2de97e862e5ca223da40a895e54e7bf24dbfb9/common/flatpak-run.c#L277
-  x11_args+=(--tmpfs /tmp/.X11-unix)
-
-  # Try to guess X socket path. This doesn't cover _everything_, but it covers some things.
-  if [[ "$DISPLAY" == *:* ]]; then
-    # recover display number from $DISPLAY formatted [host]:num[.screen]
-    display_nr=''${DISPLAY/#*:} # strip host
-    display_nr=''${display_nr/%.*} # strip screen
-    local_socket=/tmp/.X11-unix/X$display_nr
-    x11_args+=(--ro-bind-try "$local_socket" "$local_socket")
-  fi
-
-  ${optionalString privateTmp ''
-    # sddm places XAUTHORITY in /tmp
-    if [[ "$XAUTHORITY" == /tmp/* ]]; then
-      x11_args+=(--ro-bind-try "$XAUTHORITY" "$XAUTHORITY")
-    fi
-
-    # dbus-run-session puts the socket in /tmp
-    IFS=";" read -ra addrs <<<"$DBUS_SESSION_BUS_ADDRESS"
-    for addr in "''${addrs[@]}"; do
-      [[ "$addr" == unix:* ]] || continue
-      IFS="," read -ra parts <<<"''${addr#unix:}"
-      for part in "''${parts[@]}"; do
-        printf -v part '%s' "''${part//\\/\\\\}"
-        printf -v part '%b' "''${part//%/\\x}"
-        [[ "$part" == path=/tmp/* ]] || continue
-        x11_args+=(--ro-bind-try "''${part#path=}" "''${part#path=}")
-      done
-    done
-  ''}
-
-  cmd=(
-    ${bubblewrap}/bin/bwrap
-    --dev-bind /dev /dev
-    --proc /proc
-    ${optionalString chdirToPwd ''--chdir "$(pwd)"''}
-    ${optionalString unshareUser "--unshare-user"}
-    ${optionalString unshareIpc "--unshare-ipc"}
-    ${optionalString unsharePid "--unshare-pid"}
-    ${optionalString unshareNet "--unshare-net"}
-    ${optionalString unshareUts "--unshare-uts"}
-    ${optionalString unshareCgroup "--unshare-cgroup"}
-    ${optionalString dieWithParent "--die-with-parent"}
-    --ro-bind /nix /nix
-    ${optionalString privateTmp "--tmpfs /tmp"}
-    # Our glibc will look for the cache in its own path in `/nix/store`.
-    # As such, we need a cache to exist there, because pressure-vessel
-    # depends on the existence of an ld cache. However, adding one
-    # globally proved to be a bad idea (see #100655), the solution we
-    # settled on being mounting one via bwrap.
-    # Also, the cache needs to go to both 32 and 64 bit glibcs, for games
-    # of both architectures to work.
-    --tmpfs ${glibc}/etc \
-    --tmpfs /etc \
-    --symlink /etc/ld.so.conf ${glibc}/etc/ld.so.conf \
-    --symlink /etc/ld.so.cache ${glibc}/etc/ld.so.cache \
-    --ro-bind ${glibc}/etc/rpc ${glibc}/etc/rpc \
-    --remount-ro ${glibc}/etc \
-    --symlink ${realInit runScript} /init \
-''
-+ optionalString fhsenv.isMultiBuild (indentLines ''
-  --tmpfs ${pkgsi686Linux.glibc}/etc \
-  --symlink /etc/ld.so.conf ${pkgsi686Linux.glibc}/etc/ld.so.conf \
-  --symlink /etc/ld.so.cache ${pkgsi686Linux.glibc}/etc/ld.so.cache \
-  --ro-bind ${pkgsi686Linux.glibc}/etc/rpc ${pkgsi686Linux.glibc}/etc/rpc \
-  --remount-ro ${pkgsi686Linux.glibc}/etc \
-'')
-+ ''
-    "''${ro_mounts[@]}"
-    "''${symlinks[@]}"
-    "''${auto_mounts[@]}"
-    "''${x11_args[@]}"
-    ${concatStringsSep "\n  " extraBwrapArgs}
-    ${containerInit} ${initArgs}
-  )
-  exec "''${cmd[@]}"
-''
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.sh b/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.sh
new file mode 100644
index 000000000000..41fe80fd6ffd
--- /dev/null
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/wrapper.sh
@@ -0,0 +1,145 @@
+ignored=(/nix /dev /proc /etc $(if [ -n "$privateTmp" ]; then echo "/tmp"; fi) )
+ro_mounts=()
+symlinks=()
+etc_ignored=()
+
+exec ${extraPreBwrapCmds}
+
+# loop through all entries of root in the fhs environment, except its /etc.
+for i in ${fhsenv}/*; do
+  path="/${i##*/}"
+  if [[ $path == '/etc' ]]; then
+    :
+  elif [[ -L $i ]]; then
+    symlinks+=(--symlink "$(readlink $i)" "$path")
+    ignored+=("$path")
+  else
+    ro_mounts+=(--ro-bind "$i" "$path")
+    ignored+=("$path")
+  fi
+done
+
+# loop through the entries of /etc in the fhs environment.
+if [[ -d ${fhsenv}/etc ]]; then
+  for i in ${fhsenv}/etc/*; do
+    path="/${i##*/}"
+    # NOTE: we're binding /etc/fonts and /etc/ssl/certs from the host so we
+    # don't want to override it with a path from the FHS environment.
+    if [[ $path == '/fonts' || $path == '/ssl' ]]; then
+      continue
+    fi
+    if [[ -L $i ]]; then
+      symlinks+=(--symlink "$i" "/etc$path")
+    else
+      ro_mounts+=(--ro-bind "$i" "/etc$path")
+    fi
+    etc_ignored+=("/etc$path")
+  done
+fi
+
+# propagate /etc from the actual host if nested
+if [[ -e /.host-etc ]]; then
+  ro_mounts+=(--ro-bind /.host-etc /.host-etc)
+else
+  ro_mounts+=(--ro-bind /etc /.host-etc)
+fi
+
+# link selected etc entries from the actual root
+for i in ${etcBindEntries[@]}; do
+  if [[ "${etc_ignored[@]}" =~ "$i" ]]; then
+    continue
+  fi
+  if [[ -e $i ]]; then
+    symlinks+=(--symlink "/.host-etc/${i#/etc/}" "$i")
+  fi
+done
+
+declare -a auto_mounts
+# loop through all directories in the root
+for dir in /*; do
+  # if it is a directory and it is not ignored
+  if [[ -d "$dir" ]] && [[ ! "${ignored[@]}" =~ "$dir" ]]; then
+    # add it to the mount list
+    auto_mounts+=(--bind "$dir" "$dir")
+  fi
+done
+
+declare -a x11_args
+# Always mount a tmpfs on /tmp/.X11-unix
+# Rationale: https://github.com/flatpak/flatpak/blob/be2de97e862e5ca223da40a895e54e7bf24dbfb9/common/flatpak-run.c#L277
+x11_args+=(--tmpfs /tmp/.X11-unix)
+
+# Try to guess X socket path. This doesn't cover _everything_, but it covers some things.
+if [[ "$DISPLAY" == *:* ]]; then
+  # recover display number from $DISPLAY formatted [host]:num[.screen]
+  display_nr=${DISPLAY/#*:} # strip host
+  display_nr=${display_nr/%.*} # strip screen
+  local_socket=/tmp/.X11-unix/X$display_nr
+  x11_args+=(--ro-bind-try "$local_socket" "$local_socket")
+fi
+
+if [ -n "$privateTmp" ]; then
+  # sddm places XAUTHORITY in /tmp
+  if [[ "$XAUTHORITY" == /tmp/* ]]; then
+    x11_args+=(--ro-bind-try "$XAUTHORITY" "$XAUTHORITY")
+  fi
+
+  # dbus-run-session puts the socket in /tmp
+  IFS=";" read -ra addrs <<<"$DBUS_SESSION_BUS_ADDRESS"
+  for addr in "${addrs[@]}"; do
+    [[ "$addr" == unix:* ]] || continue
+    IFS="," read -ra parts <<<"${addr#unix:}"
+    for part in "${parts[@]}"; do
+      printf -v part '%s' "${part//\\/\\\\}"
+      printf -v part '%b' "${part//%/\\x}"
+      [[ "$part" == path=/tmp/* ]] || continue
+      x11_args+=(--ro-bind-try "${part#path=}" "${part#path=}")
+    done
+  done
+fi
+ia32cmd=(
+    --tmpfs ${ia32Glibc}/etc \
+    --symlink /etc/ld.so.conf ${ia32Glibc}/etc/ld.so.conf \
+    --symlink /etc/ld.so.cache ${ia32Glibc}/etc/ld.so.cache \
+    --ro-bind ${ia32Glibc}/etc/rpc ${ia32Glibc}/etc/rpc \
+    --remount-ro ${ia32Glibc}/etc
+)
+cmd=(
+  ${bubblewrap}/bin/bwrap
+  --dev-bind /dev /dev
+  --proc /proc
+  $(if [ -n "$chdirToPwd" ]; then echo "--chdir $(pwd)"; fi)
+  $(if [ -n "$unshareUser" ]; then echo "--unshare-user"; fi)
+  $(if [ -n "$unshareIpc" ]; then echo "--unshare-ipc"; fi)
+  $(if [ -n "$unsharePid" ]; then echo "--unshare-pid"; fi)
+  $(if [ -n "$unshareNet" ]; then echo "--unshare-net"; fi)
+  $(if [ -n "$unshareUts" ]; then echo "--unshare-uts"; fi)
+  $(if [ -n "$unshareCgroup" ]; then echo "--unshare-cgroup"; fi)
+  $(if [ -n "$dieWithParent" ]; then echo "--die-with-parent"; fi)
+  --ro-bind /nix /nix
+  $(if [ -n "$privateTmp" ]; then echo "--tmpfs /tmp"; fi)
+  # Our glibc will look for the cache in its own path in `/nix/store`.
+  # As such, we need a cache to exist there, because pressure-vessel
+  # depends on the existence of an ld cache. However, adding one
+  # globally proved to be a bad idea (see #100655), the solution we
+  # settled on being mounting one via bwrap.
+  # Also, the cache needs to go to both 32 and 64 bit glibcs, for games
+  # of both architectures to work.
+  --tmpfs ${glibc}/etc \
+  --tmpfs /etc \
+  --symlink /etc/ld.so.conf ${glibc}/etc/ld.so.conf \
+  --symlink /etc/ld.so.cache ${glibc}/etc/ld.so.cache \
+  --ro-bind ${glibc}/etc/rpc ${glibc}/etc/rpc \
+  --remount-ro ${glibc}/etc \
+  --symlink ${realInit} /init \
+  $(if [ -n "$isMultiBuild" ]; then echo ${ia32cmd[@]};  fi)
+  ${ro_mounts[@]}
+  ${symlinks[@]}
+  ${auto_mounts[@]}
+  ${x11_args[@]}
+  ${extraBwrapArgs[@]}
+  ${containerInit}
+  #the init args often rely on variables like $@
+  $(eval "echo $initArgs")
+)
+exec ${cmd[@]}
