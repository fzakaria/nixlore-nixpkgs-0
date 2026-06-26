From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blesh: build from source
Date: Fri, 26 Jun 2026 17:29:30 +0000
Message-ID: <530376.c4811863743@nixpkgs.nixlore.dev>
In-Reply-To: <530376@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376#issuecomment-4811863743
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commits 854bc19 and later seem to break blesh for me, as the shell takes no key inputs after sourcing `$(blesh-share)/ble.sh` (even after `rm -rf $HOME/.cache/blesh/ $HOME/.local/state/blesh/` is executed). the error may relate to the fact that the hashes are not inculuded in the result build, as shown in the shell output below:

shell output
```shell
> nix-info -m

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35pre20260619_f8bb823a`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

> diff -U 3 -H -d -r -N -x blesh-share -x '*.md' -- $(nix build --print-out-paths github:nixos/nixpkgs/4e464d9ca765b1654a7c7ef30053925cf2904c2b#blesh) $(nix build --print-out-paths github:nixos/nixpkgs/854bc198f2d3b2c047fe8bfcc42f7665c7cf2d56#blesh)

diff -U 3 -H -d -r -N -x blesh-share -x '*.md' -- /nix/store/y5a16a5h325d70wi11c7lbj4kkkdmv1b-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/ble.sh /nix/store/fc5919zlasl1y75if092ymnd3dm6c1j3-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/ble.sh
--- /nix/store/y5a16a5h325d70wi11c7lbj4kkkdmv1b-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/ble.sh	1970-01-01 07:00:01.000000000 +0700
+++ /nix/store/fc5919zlasl1y75if092ymnd3dm6c1j3-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/ble.sh	1970-01-01 07:00:01.000000000 +0700
@@ -26,7 +26,7 @@
 # Source: /lib/core-debug-def.sh
 # Source: /contrib/integration/bash-preexec-def.sh
 {
-  _ble_init_version=0.4.0-nightly+b99cadb
+  _ble_init_version=0.4.0-devel4+b99cadb
   _ble_init_exit=
   _ble_init_command=
   _ble_init_skip=
@@ -1536,7 +1536,7 @@
       ble/util/print "ble.sh: XDG_CACHE_HOME='$XDG_CACHE_HOME' doesn't have a proper permission." >&2
     return 1
   fi
-  local ver=${BLE_VERSINFO[0]}.${BLE_VERSINFO[1]}
+  local ver=$BLE_VERSION
   ble/base/.create-user-directory _ble_base_cache "$cache_dir/blesh/$ver"
 }
 function ble/base/initialize-cache-directory {
@@ -1663,12 +1663,12 @@
   builtin eval -- "$_ble_bash_POSIXLY_CORRECT_local_leave"
   source -- "$_ble_base/ble.sh" "${_ble_local_options[@]}"
 }
-_ble_base_repository=release:nightly-20260310+b99cadb
+_ble_base_repository='/build/source'
 _ble_base_branch='master'
 _ble_base_repository_url=https://github.com/akinomyoga/ble.sh
-_ble_base_build_git_version='git version 2.53.0'
-_ble_base_build_make_version='GNU Make 4.3'
-_ble_base_build_gawk_version='GNU Awk 5.2.1, API 3.2, PMA Avon 8-g1, (GNU MPFR 4.2.1, GNU MP 6.3.0)'
+_ble_base_build_git_version=''
+_ble_base_build_make_version='GNU Make 4.4.1'
+_ble_base_build_gawk_version='GNU Awk 5.4.0, API 4.1, PMA Avon 8-g1'
 function ble-update/.check-install-directory-ownership {
   if [[ ! -O $_ble_base ]]; then
     ble/util/print 'ble-update: install directory is owned by another user:' >&2
@@ -11394,7 +11394,7 @@
   function ble/decode/cmap/initialize { return 0; }
   local init=$_ble_base/lib/init-cmap.sh
   local dump=$_ble_base_cache/decode.cmap.$_ble_decode_kbd_ver.$TERM.dump
-  local hash='015701ad744b9fdedb46d589a94ac9af5a8fdb60'
+  local hash=''
   if [[ -s $dump && $dump -nt $init ]]; then
     source -- "$dump"
     [[ $_ble_decode_cmap_cache_hash == "$hash" ]] && return 0
@@ -11542,7 +11542,7 @@
   _ble_decode_bind_encoding=$bleopt_input_encoding
   local file=$_ble_base_cache/decode.bind.$_ble_bash.$_ble_decode_bind_encoding.bind
   ble/term/rl-convert-meta/enter
-  local hash='d2348e25759c982a945fb64c2a8bce9940f78eae'
+  local hash=''
   local _ble_decode_bind_cache_hash=
   [[ -s $file && $file -nt $_ble_base/lib/init-bind.sh ]] && source -- "$file"
   if [[ $_ble_decode_bind_cache_hash != "$hash" ]]; then
diff -U 3 -H -d -r -N -x blesh-share -x '*.md' -- /nix/store/y5a16a5h325d70wi11c7lbj4kkkdmv1b-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-bind.sh /nix/store/fc5919zlasl1y75if092ymnd3dm6c1j3-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-bind.sh
--- /nix/store/y5a16a5h325d70wi11c7lbj4kkkdmv1b-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-bind.sh	1970-01-01 07:00:01.000000000 +0700
+++ /nix/store/fc5919zlasl1y75if092ymnd3dm6c1j3-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-bind.sh	1970-01-01 07:00:01.000000000 +0700
@@ -87,7 +87,7 @@
     fi
   done
   ble/function#try ble/encoding:"$bleopt_input_encoding"/generate-binder
-  local hash='d2348e25759c982a945fb64c2a8bce9940f78eae'
+  local hash=''
   ble/util/print "_ble_decode_bind_cache_hash='$hash'" >&3
 }
 function ble/init:bind/generate-binder {
diff -U 3 -H -d -r -N -x blesh-share -x '*.md' -- /nix/store/y5a16a5h325d70wi11c7lbj4kkkdmv1b-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-cmap.sh /nix/store/fc5919zlasl1y75if092ymnd3dm6c1j3-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-cmap.sh
--- /nix/store/y5a16a5h325d70wi11c7lbj4kkkdmv1b-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-cmap.sh	1970-01-01 07:00:01.000000000 +0700
+++ /nix/store/fc5919zlasl1y75if092ymnd3dm6c1j3-blesh-0.4.0-devel3-unstable-2026-03-10/share/blesh/lib/init-cmap.sh	1970-01-01 07:00:01.000000000 +0700
@@ -311,7 +311,7 @@
   ble/edit/info/immediate-show text 'ble.sh: generating "'"$dump"'"...'
   ble/init:cmap/initialize-kbd
   ble/init:cmap/initialize-keys
-  local hash='015701ad744b9fdedb46d589a94ac9af5a8fdb60'
+  local hash=''
   ble-bind -D | ble/bin/awk -v hash="$hash" '
     {
       sub(/^declare +(-[aAilucnrtxfFgGI]+ +)?/, "");
```
