From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-store-2.33pre20251107_479b6b73
Date: Sat, 06 Dec 2025 07:55:04 +0000
Message-ID: <468358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468358
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix flake update --impure && TMPDIR=/tmp nixos-rebuild switch --flake '/etc/nixos' --impure --verbose -j2 --cores 4 -v -k

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/l5j0wn1bf2ww80hil0mlngamrdmanj6m-unit-generate-shutdown-ramfs.service.drv'...
error: Cannot build '/nix/store/7da77kcb6wjznj811qkdb4rsckvbllwr-nix-store-2.33pre20251107_479b6b73.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/40sbmyffia2j4wgp4wq322v11c72id7k-nix-store-2.33pre20251107_479b6b73-debug
         /nix/store/8wkxns1kxxyyn0llkij7h309i47l11qm-nix-store-2.33pre20251107_479b6b73-dev
         /nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73
       Last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vyscxr331kk8g5q8cs1spkl4f5bqrchc-source
       > source root is source/./src/libstore
       > separate-debug-info: recording checksum of source files for debug support...
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > mesonConfigurePhase flags: --prefix=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73 --libdir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/lib --libexecdir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/libexec --bindir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/bin --sbindir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/sbin --includedir=/nix/store/8wkxns1kxxyyn0llkij7h309i47l11qm-nix-store-2.33pre20251107_479b6b73-dev/include --mandir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/share/man --infodir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/share/info --localedir=/nix/store/zrpw7zq6h0cc01w75hhsyf1nwqc2dlra-nix-store-2.33pre20251107_479b6b73/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=release -Dseccomp-sandboxing=enabled -Dembedded-sandbox-shell=false -Ds3-aws-auth=enabled -Dsandbox-shell=/nix/store/rj4hri5qpi22xqx6sarh4i2js52dmk7l-busybox-1.36.1/bin/busybox -Db_lto=true
       > The Meson build system
       > Version: 1.9.1
       > Source dir: /build/source/src/libstore
       > Build dir: /build/source/src/libstore/build
       > Build type: native build
       >
       > meson.build:1:0: ERROR: Unknown option: "s3-aws-auth".
       >
       > A full log can be found at /build/source/src/libstore/build/meson-logs/meson-log.txt
       For full logs, run:
         nix log /nix/store/7da77kcb6wjznj811qkdb4rsckvbllwr-nix-store-2.33pre20251107_479b6b73.drv
error: Cannot build '/nix/store/z01wwqxjygbj7255v9f906lr8w28k2v9-nix-fetchers-2.33pre20251107_479b6b73.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1m2yj1p62c40bvf7j70byxdvg8ljnsg0-nix-fetchers-2.33pre20251107_479b6b73
         /nix/store/8n503ckja2w86xpgmk27kkpr55jz050f-nix-fetchers-2.33pre20251107_479b6b73-dev
         /nix/store/anbs3rhkzphqbn9xc4ni2g9gmbkmvd00-nix-fetchers-2.33pre20251107_479b6b73-debug
error: Cannot build '/nix/store/gglls541wp0zh1654r6hn7bslk1myzm4-nix-perl-2.33pre20251107_479b6b73.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2b6ljr2x8108msglwwvync0lqcwxw2fv-nix-perl-2.33pre20251107_479b6b73
error: Cannot build '/nix/store/89wyza3izmir1h9l965445f9rdfnby3b-nix-store-c-2.33pre20251107_479b6b73.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9xvb2scp2smqysmlkrx775jp38yc3jzv-nix-store-c-2.33pre20251107_479b6b73-debug
         /nix/store/g0q4jv9knzhj088a2qpahw7ila8v3hcg-nix-store-c-2.33pre20251107_479b6b73
         /nix/store/n4j20pnb8y53wipnhqyh1sslwssp77d9-nix-store-c-2.33pre20251107_479b6b73-dev
error: Cannot build '/nix/store/2li03ri72k1cpfsyz8d7ca3cszn60mic-nix-expr-2.33pre20251107_479b6b73.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/b36raw5cv4d0mqpryr7i2xjpmqq97gy4-nix-expr-2.33pre20251107_479b6b73-debug
         /nix/store/bq7vfi6as6508jx91llwb2l1brnlmkkq-nix-expr-2.33pre20251107_479b6b73-dev
         /nix/store/jxvmxk1zlk9k9hhm10i9n9bjv0wmb3bh-nix-expr-2.33pre20251107_479b6b73
error: Cannot build '/nix/store/3971malbb3x2i3q6fgm1vyfqhi5js84y-nix-expr-c-2.33pre20251107_479b6b73.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/7242dnij3p9v194fw187p4injakja3jn-nix-expr-c-2.33pre20251107_479b6b73-debug
         /nix/store/c04rmmd4my9nxhb5dzzms011p471i1xk-nix-expr-c-2.33pre20251107_479b6b73-dev
         /nix/store/rbrbmr4gmc8hjcdhrfbsgzmjpldggiri-nix-expr-c-2.33pre20251107_479b6b73
error: Cannot build '/nix/store/iy8j10da65b2px71s1x19hrqgs644x7q-nix-flake-2.33pre20251107_479b6b73.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/jyz6nw0dsvh0q8jnzzkkqwi1i8wg6wgs-nix-flake-2.33pre20251107_479b6b73-debug
         /nix/store/wx2h50k5nlhqwgmm35s4plb3lxrq03fi-nix-flake-2.33pre20251107_479b6b73
         /nix/store/xjppdnpdi9nc46ilh5dpj2az60kfj92m-nix-flake-2.33pre20251107_479b6b73-dev
error: Cannot build '/nix/store/hvyhakw0pn0c1mnxzib69gd4hgg36ia2-nix-main-2.33pre20251107_479b6b73.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/3pgj1n1lapfn0z6zdixbcv3jn2zh3z08-nix-main-2.33pre20251107_479b6b73-dev
         /nix/store/d7pnfb0z4lf9sjmd0ylcdk3src5zak2f-nix-main-2.33pre20251107_479b6b73-debug
         /nix/store/jxdbymsx454l7h9in136piwywjzr8cpa-nix-main-2.33pre20251107_479b6b73
error: Cannot build '/nix/store/iqvkw92770cb0fckv5wx21qcxmx8jibb-nix-cmd-2.33pre20251107_479b6b73.drv'.
       Reason: 5 dependencies failed.
       Output paths:
         /nix/store/4dx30z9vwnfs32qcifp1frvljyb937hq-nix-cmd-2.33pre20251107_479b6b73-dev
         /nix/store/k3is5by8pfbmilxhvwra6f9vagb5qqq0-nix-cmd-2.33pre20251107_479b6b73
         /nix/store/xb3q16gdpn8rs8aml125gdas55s8kfpm-nix-cmd-2.33pre20251107_479b6b73-debug
error: Cannot build '/nix/store/m2kq5bih2xm9hbfil9cq9c3b3s1sq0fa-nix-fetchers-c-2.33pre20251107_479b6b73.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/kb1gg4skg1xmybhp5wpc1ihmfdgrsfyq-nix-fetchers-c-2.33pre20251107_479b6b73-debug
         /nix/store/mrqgm5shm68p25v8kfwnyyxz124dcvaq-nix-fetchers-c-2.33pre20251107_479b6b73
         /nix/store/xfbwhw4a2m6y5gq1rf6fc5lr8hcflbx3-nix-fetchers-c-2.33pre20251107_479b6b73-dev
error: Cannot build '/nix/store/nc053gbx9w50qfsa3f6pp2aq292avvfl-nix-main-c-2.33pre20251107_479b6b73.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/7lmjwjl886vg6v7bp1rfzxkk1wi0cdpi-nix-main-c-2.33pre20251107_479b6b73-dev
         /nix/store/w10n54qa75cnrdm3fm9j0dba04w4623x-nix-main-c-2.33pre20251107_479b6b73
         /nix/store/z0vxiyyf8ra6b54770n90l0hcfqw0w6g-nix-main-c-2.33pre20251107_479b6b73-debug
error: Cannot build '/nix/store/n79gp36zy8jrxrk7n2jni3fxrxxx1hkf-nix-2.33pre20251107_479b6b73.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/nx1hf6686g1xpf5vs0iic97igm82z5vs-nix-2.33pre20251107_479b6b73
         /nix/store/r96prgv2cb3xsjjrqihb7c6pv80lns9l-nix-2.33pre20251107_479b6b73-debug
error: Cannot build '/nix/store/1f8islg0h41liwsqmr4spsrakgnkyjpp-nix-flake-c-2.33pre20251107_479b6b73.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/8w4vp3w8c5c6f3rs3xdddgcjp9s1kpib-nix-flake-c-2.33pre20251107_479b6b73-debug
         /nix/store/k4blsq3vq1xh17zsd1anqf9l8xa94482-nix-flake-c-2.33pre20251107_479b6b73-dev
         /nix/store/v0c2cjv1pd4w1py4lj26g3ai6xy0vscr-nix-flake-c-2.33pre20251107_479b6b73
error: Cannot build '/nix/store/pzfrdr9pp049z51n1z1s4k2r94drpman-nix-manual-2.33pre20251107_479b6b73.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vsrx56k15qwyk3jxxhv38yjkvfnkkimv-nix-manual-2.33pre20251107_479b6b73
         /nix/store/x4qwi84r6rkh03fw5mmkir3n6y934vdj-nix-manual-2.33pre20251107_479b6b73-man
error: Cannot build '/nix/store/5gdh41mbpnh65543b0avchdmrvpxkadh-devenv-nix-2.30.4.drv'.
       Reason: 14 dependencies failed.
       Output paths:
         /nix/store/19n29zcaw02vn7xhcbya9cgpcp2bl9ag-devenv-nix-2.30.4-doc
         /nix/store/id678w1778pakpshw0kbspm7jkaqyg6l-devenv-nix-2.30.4-man
         /nix/store/py5zzg0kqz2bcrl6x57fh3skxp683g3w-devenv-nix-2.30.4-dev
         /nix/store/sp8s3dbzzx13ih3w8qm9c1nbj9psqa2h-devenv-nix-2.30.4
error: Cannot build '/nix/store/i8gihqhijbzqgm511qpa32scm1rvwx87-devenv-1.11.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c5aamkix1zg197hig1gniypirhgskvv3-devenv-1.11.2
error: Cannot build '/nix/store/7srxb234r5c40ncbkmqdmnyl4m2jypyv-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/la7chcl5n4v40iz9rv5iz516xh3m3wbb-system-path
error: Cannot build '/nix/store/5d8mmk2l8mn84z98pfs1p1vjzd40q5h3-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h3dzja0241z9hihh22vav89r4gd8pham-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/hqp3kq3wlk8fsjgc6r3fg279swq96bzd-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/71d1cxykn9vg1yllnwkbp57n075rqgy1-dbus-1
error: Cannot build '/nix/store/fg52f16w21hmvl7qslag1ddrrx7ca9d6-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2cv1wbhymqffvnb9ng8s1avgpb4kwagk-unit-accounts-daemon.service
error: Cannot build '/nix/store/2wqh6f1fc9lnznqlzk0iab2yrghmcnd8-X-Restart-Triggers-dbus.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6q8yxl5rj6gxlwpxqpha0wrh7wqwk3vz-X-Restart-Triggers-dbus
error: Cannot build '/nix/store/zbpzs9jc8z17m4fpxx6dmh0piqk7xxj9-unit-polkit.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/39iljmx7xj5b0r8qbfxpfi7xzf7fp6gj-unit-polkit.service
error: Cannot build '/nix/store/2ys33sm3frrcnghysm7a53jll17rbq5l-unit-dbus.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lhk2wm1kh6k2vrxylkl4pmzr2bs32sdr-unit-dbus.service
error: Cannot build '/nix/store/h8a61r1hrncp54byqj7qm49kjj1axmrn-unit-dbus.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bpazp7dncwh0n8vbfxw2d6sdds5l4h7y-unit-dbus.service
error: Cannot build '/nix/store/wgfmvknasfgrlv3c8ls8zkjb0wmrl6x3-system-units.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/8z56hcd19xssdys7l41jsnimhqbcil8b-system-units
error: Cannot build '/nix/store/alzffjn8xld9h43hknr2kfwav88wfgq1-user-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/176sdjqgjafl4v158f46q8zvqb3kbc6a-user-units
error: Cannot build '/nix/store/h5gklmxr21rfxp0v6xii6gbjba87vwal-etc.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/6q2kfk8bdnn5sc76fx98j1zmvjlqhlwk-etc
error: Cannot build '/nix/store/zmh96ixq4vcbb83lqimw0n8908q1p7gr-nixos-system-andrew-26.05.20251206.a6f0213.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/zbimknrckr2mqy5wfvzz3rd3f85vgxys-nixos-system-andrew-26.05.20251206.a6f0213
Traceback (most recent call last):
  File "/nix/store/b20vh6rj1n6x0wi44nvadav67wdk9mz8-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 352, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/b20vh6rj1n6x0wi44nvadav67wdk9mz8-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 315, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<6 lines>...
        grouped_nix_args=grouped_nix_args,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/b20vh6rj1n6x0wi44nvadav67wdk9mz8-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/services.py", line 301, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<5 lines>...
        grouped_nix_args=grouped_nix_args,
    )
  File "/nix/store/b20vh6rj1n6x0wi44nvadav67wdk9mz8-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/services.py", line 173, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | grouped_nix_args.flake_build_flags,
    )
  File "/nix/store/b20vh6rj1n6x0wi44nvadav67wdk9mz8-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 87, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/b20vh6rj1n6x0wi44nvadav67wdk9mz8-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/process.py", line 137, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."andrew".config.system.build.toplevel', '--no-link', '-vv', '--max-jobs', '2', '--cores', '4', '--keep-going', '--impure']' returned non-zero exit status 1.
```
### Additional context

> meson.build:1:0: ERROR: Unknown option: "s3-aws-auth".

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.10, NixOS, 26.05 (Yarara), 26.05.20251205.88769eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/aw63zm5cli5r2150nbkb5hd6vvdk42j1-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468358
