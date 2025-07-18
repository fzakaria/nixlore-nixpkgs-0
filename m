From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix flake update` on system flake seems to break `nixos-rebuild` some times
Date: Fri, 18 Jul 2025 10:29:25 +0000
Message-ID: <426332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426332
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### summary

`nix flake update` on system flake seems to break `nixos-rebuild` some times

* the previous breakage on nixos/nixpkgs@08f22084e6085d19bcfb4be30d1ca76ecb96fe54 was fixed by update to nixos/nixpkgs@4206c4cb56751df534751b058295ea61357bbbaa.
* no idea about current breakage.

### details

currently it seems random, and i become clueless.
i want to be more knowledgeable/informed about it.

.
* why does this happen?
* is it error on my side, or nixpkgs side?
* what should i do when this happens?
* can i do something feasible to avoid it?

.
* is it supposed to be reported somewhere? or where else can i know more about it [the particular breakage].
* where can i track its status?
  i am thinking like https://status.github.com/

### environment
```console
$ nixos-version 
25.11.20250621.4206c4c (Xantusia)

$ nix --version 
nix (Nix) 2.28.3
```
### attachments

#### outputs on `62e0f05e`

-
 `nixos-rebuild`
```console
$ sudo nixos-rebuild switch --verbose
[sudo] password for ....: 
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc-fixyPos#nixosConfigurations."nixos".config.system.build.nixos-rebuild', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0\n', stderr=None
debug: nixos_rebuild: detected newer version of script, re-exec'ing, current=/nix/store/crx6pv7wdq0byxj69nk0kn5v1r557p9p-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild, new=/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc-fixyPos#nixosConfigurations."nixos".config.system.build.toplevel', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
these 53 derivations will be built:
  /nix/store/0id19cwp32zccrh7clr0c67pcnizfi37-thunderbird-140.0.1.drv
    ...
  /nix/store/b4cxrgl2yl4k16w8hki1yk7bsrazpz20-nixos-system-nixos-25.11.20250714.62e0f05.drv
these 400 paths will be fetched (702.16 MiB download, 3457.37 MiB unpacked):
  /nix/store/biaxcjm6fqy1ijrvsdknb82y442x8rhg-abseil-cpp-20250512.1
    ...
  /nix/store/kj2lzp3b151j12xx3x029cqfm160qr5w-zvbi-0.2.44
copying path '/nix/store/mf1a8xrz79jx5m97xbqgkw8g2h6pb8la-cinnamon-settings-daemon-6.4.3' from 'https://cache.nixos.org'...
  ...
copying path '/nix/store/45f34mnhgkhq0yczjv4n967mxcn98rrc-fluidsynth-2.4.6' from 'https://cache.nixos.org'...
error: builder for '/nix/store/id23bz3ybqs4rpa6svwy2w41ypa0pp41-dvdauthor-0.7.2.drv' failed with exit code 1;
       last 25 log lines:
       > patching file src/Makefile.am
       > Running phase: autoreconfPhase
       > autoreconf: export WARNINGS=
       > autoreconf: Entering directory '.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force
       > configure.ac:137: warning: macro 'AM_ICONV' not found in library
       > autoreconf: configure.ac: tracing
       > autoreconf: running: libtoolize --copy --force
       > libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'autotools'.
       > libtoolize: copying file 'autotools/ltmain.sh'
       > libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
       > libtoolize: and rerunning libtoolize and aclocal.
       > libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
       > autoreconf: configure.ac: not using Intltool
       > autoreconf: configure.ac: not using Gtkdoc
       > autoreconf: running: aclocal --force
       > configure.ac:137: warning: macro 'AM_ICONV' not found in library
       > autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
       > configure.ac:141: warning: AC_OUTPUT should be used without arguments.
       > configure.ac:141: You should run autoupdate.
       > configure.ac:137: error: possibly undefined macro: AM_ICONV
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/id23bz3ybqs4rpa6svwy2w41ypa0pp41-dvdauthor-0.7.2.drv
error: 1 dependencies of derivation '/nix/store/3c0c9ww2wp1qqzcp28msadawa2xm2ilm-brasero-3.12.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8627jn789rv7bcwvbzxn4ca7qp9mzilf-brasero-3.12.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygrdzp7mxqn5nprp6gbsylmavvdsm12m-pix-3.4.5.drv' failed to build
copying path '/nix/store/knwlnp88kxr18zbqp8zs4x3a4s8hbl5d-blueman-2.4.6' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/b8xyyl0a4rmabdq2h4rngjdv7czxhfbg-system-path.drv' failed to build
copying path '/nix/store/wk51h4m05qpv852lk20qv4xpcdi76smf-gnum4-1.4.20' from 'https://cache.nixos.org'...
copying path '/nix/store/qkincs6cnkvbx0rg342acf6991frxcbs-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/yqgwi0gsgwf30wdrxg7jqrlwl83kmfkp-gnutls-3.8.9-bin' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/b4cxrgl2yl4k16w8hki1yk7bsrazpz20-nixos-system-nixos-25.11.20250714.62e0f05.drv' failed to build
Traceback (most recent call last):
  ...
[ble: exit 1]
```
-
Traceback
```
Traceback (most recent call last):
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 367, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 325, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<10 lines>...
        flake_common_flags=flake_common_flags,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 303, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<9 lines>...
        flake_common_flags=flake_common_flags,
    )
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 173, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 88, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc-fixyPos#nixosConfigurations."nixos".config.system.build.toplevel', '-v', '--no-link']' returned non-zero exit status 1.
```
#### outputs on `08f22084e6`

[issue-mag]: https://github.com/NixOS/nixpkgs/issues?q=dvdauthor%20label%3A%220.kind%3A%20build%20failure%22 "Repo Issues"

These logs seem to **indeed be outdated**, as:
* the [issue][issue-mag] is most likely: https://github.com/NixOS/nixpkgs/issues/418548 considering the timeline and all;
  and these logs don't seem to match with that.
* these logs to be exact same as the logs above, even for the hashes.

<strike>

details on this command run

the logs are from today's run by checking out the commit corresponding to that time.
i feel these were similar back then too.

though, the "logs from today's run" shouldn't really matter for the nix pkg manager as far as i understand as everything from the config (via git) and channel (via flake.lock) was same as back then, and the online repo cache seems not to be disposed.

but i have still shared this nuance just for records.

-
 `nixos-rebuild`
```console
$ sudo nixos-rebuild test --verbose
[sudo] password for ....: 
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc-fixyPos#nixosConfigurations."nixos".config.system.build.nixos-rebuild', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0\n', stderr=None
debug: nixos_rebuild: detected newer version of script, re-exec'ing, current=/nix/store/crx6pv7wdq0byxj69nk0kn5v1r557p9p-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild, new=/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc-fixyPos#nixosConfigurations."nixos".config.system.build.toplevel', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
these 52 derivations will be built:
  /nix/store/0id19cwp32zccrh7clr0c67pcnizfi37-thunderbird-140.0.1.drv
    ...
  /nix/store/b4cxrgl2yl4k16w8hki1yk7bsrazpz20-nixos-system-nixos-25.11.20250714.62e0f05.drv
these 375 paths will be fetched (509.23 MiB download, 2697.74 MiB unpacked):
  /nix/store/biaxcjm6fqy1ijrvsdknb82y442x8rhg-abseil-cpp-20250512.1
    ...
  /nix/store/kj2lzp3b151j12xx3x029cqfm160qr5w-zvbi-0.2.44
copying path '/nix/store/kx0x178x62asqgxwn2j98jdl43bn22aa-lightdm-1.32.0' from 'https://cache.nixos.org'...
  ...
copying path '/nix/store/c8rqarrgd21hrpvnsr8wxc1x4apswpw4-icu4c-76.1' from 'https://cache.nixos.org'...
error: builder for '/nix/store/id23bz3ybqs4rpa6svwy2w41ypa0pp41-dvdauthor-0.7.2.drv' failed with exit code 1;
       last 25 log lines:
       > patching file src/Makefile.am
       > Running phase: autoreconfPhase
       > autoreconf: export WARNINGS=
       > autoreconf: Entering directory '.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force
       > configure.ac:137: warning: macro 'AM_ICONV' not found in library
       > autoreconf: configure.ac: tracing
       > autoreconf: running: libtoolize --copy --force
       > libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'autotools'.
       > libtoolize: copying file 'autotools/ltmain.sh'
       > libtoolize: Consider adding 'AC_CONFIG_MACRO_DIRS([m4])' to configure.ac,
       > libtoolize: and rerunning libtoolize and aclocal.
       > libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
       > autoreconf: configure.ac: not using Intltool
       > autoreconf: configure.ac: not using Gtkdoc
       > autoreconf: running: aclocal --force
       > configure.ac:137: warning: macro 'AM_ICONV' not found in library
       > autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
       > configure.ac:141: warning: AC_OUTPUT should be used without arguments.
       > configure.ac:141: You should run autoupdate.
       > configure.ac:137: error: possibly undefined macro: AM_ICONV
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/id23bz3ybqs4rpa6svwy2w41ypa0pp41-dvdauthor-0.7.2.drv
error: 1 dependencies of derivation '/nix/store/3c0c9ww2wp1qqzcp28msadawa2xm2ilm-brasero-3.12.3.drv' failed to build
copying path '/nix/store/19dp143k875ff0bbx1wgl2paiwx4cz7h-inxi-3.3.38-1' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/8627jn789rv7bcwvbzxn4ca7qp9mzilf-brasero-3.12.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygrdzp7mxqn5nprp6gbsylmavvdsm12m-pix-3.4.5.drv' failed to build
copying path '/nix/store/2ldf235qfmw285brj4908j04lq53v28r-keybinder3-0.3.2' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/b8xyyl0a4rmabdq2h4rngjdv7czxhfbg-system-path.drv' failed to build
copying path '/nix/store/9f2m59lq7wdx32xd1bfjdbkhdr6l0w9m-keyutils-1.6.3-lib' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/b4cxrgl2yl4k16w8hki1yk7bsrazpz20-nixos-system-nixos-25.11.20250714.62e0f05.drv' failed to build
Traceback (most recent call last):
  ...
[ble: exit 1]
```
-
Traceback
```
Traceback (most recent call last):
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 367, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 325, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<10 lines>...
        flake_common_flags=flake_common_flags,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 303, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<9 lines>...
        flake_common_flags=flake_common_flags,
    )
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/services.py", line 173, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | {"no_link": no_link, "dry_run": dry_run},
    )
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 88, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/q1qhdqxp9vmq2jx4am0hil585qqqnzxq-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc-fixyPos#nixosConfigurations."nixos".config.system.build.toplevel', '-v', '--no-link']' returned non-zero exit status 1.
```
</strike>

#### inputs
`flake.nix` and `flake.lock`s showing faulty `nixos-unstable` commits.

- 
```nix
  inputs.nixpkgs = {
    url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };
```
-
flake.lock (2025-07-15): `nixos/nixpkgs@62e0f05ede1da0d54515d4ea8ce9c733f12d9f08`
```
github:nixos/nixpkgs/62e0f05ede1da0d54515d4ea8ce9c733f12d9f08?narHash=sha256-JHQbm+OcGp32wAsXTE/FLYGNpb+4GLi5oTvCxwSoBOA%3D
```
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1752480373,
        "narHash": "sha256-JHQbm+OcGp32wAsXTE/FLYGNpb+4GLi5oTvCxwSoBOA=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "62e0f05ede1da0d54515d4ea8ce9c733f12d9f08",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}

```
-
flake.lock (2025-06-21): `nixos/nixpkgs@08f22084e6085d19bcfb4be30d1ca76ecb96fe54`
```
github:nixos/nixpkgs/08f22084e6085d19bcfb4be30d1ca76ecb96fe54?narHash=sha256-XE/lFNhz5lsriMm/yjXkvSZz5DfvKJLUjsS6pP8EC50%3D
```
```diff
--- a/flake.lock
+++ b/flake.lock
@@ -2,11 +2,11 @@
   "nodes": {
     "nixpkgs": {
       "locked": {
-        "lastModified": 1748190013,
-        "narHash": "sha256-R5HJFflOfsP5FBtk+zE8FpL8uqE7n62jqOsADvVshhE=",
+        "lastModified": 1750365781,
+        "narHash": "sha256-XE/lFNhz5lsriMm/yjXkvSZz5DfvKJLUjsS6pP8EC50=",
         "owner": "nixos",
         "repo": "nixpkgs",
-        "rev": "62b852f6c6742134ade1abdd2a21685fd617a291",
+        "rev": "08f22084e6085d19bcfb4be30d1ca76ecb96fe54",
         "type": "github"
       },
       "original": {
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426332
