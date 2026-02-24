From: "caleb-reyes-op" <caleb-reyes-op@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.jeepney installCheck fails on darwin: dbus-run-session / DBUS_LAUNCHD_SESSION_BUS_SOCKET
Date: Tue, 24 Feb 2026 20:27:24 +0000
Message-ID: <493775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493775
X-GitHub-Login: caleb-reyes-op
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Building python313Packages.jeepney on macOS (darwin) fails during installCheckPhase. 

The check attempts to start a D-Bus session (dbus-run-session / dbus-daemon) and errors with DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty. This breaks dependents such as python313Packages.secretstorage and (in my case) yt-dlp.

### Steps to reproduce

on MacOS, run 

```shell
nix build github:NixOS/nixpkgs/nixpkgs-unstable#python313Packages.jeepney
```

### Expected behaviour

python313Packages.jeepney builds successfully on darwin (or at least does not fail due to D-Bus session startup in install checks)

### Screenshots

_No response_

### Relevant log output

```console
***Direct output from the nix build command***

Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ff7n65gg7ay5i3c5v6p2df3n7qy50f6l-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/pytest.ini"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mjeepney-0.9.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jeepney-0.9.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed jeepney-0.9.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-61958-2514515101/ in /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9...
patching script interpreter paths in /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9
stripping (with command strip and flags -S) in  /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9/lib
checking for references to /nix/var/nix/builds/nix-61958-2514515101/ in /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist...
patching script interpreter paths in /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
dbus-daemon[62341]: Failed to start message bus: launchd's environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.

dbus-run-session: EOF reading address from bus daemon

-------------------------------------------------------------------------
-------------------------------------------------------------------------
-------------------------------------------------------------------------
-------------------------------------------------------------------------

***Output from running my usual switch command***

> Running phase: installCheckPhase
       > dbus-daemon[44792]: Failed to start message bus: launchd's environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.
       >
       > dbus-run-session: EOF reading address from bus daemon
       For full logs, run:
         nix log /nix/store/676svfcmnsjpcz0pi186yx7528k2b707-python3.13-jeepney-0.9.drv
pythoncheck.sh> building '/nix/store/36xlb9rfjhx562n89craiplzs4aanxdi-pythoncheck.sh.drv'
error: Cannot build '/nix/store/jz6ngyx3ap5mx02s532ycsyhjc1iz2fc-python3.13-secretstorage-3.5.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/987z14i3a2h4bbccj7n4wm0pfb27c3a2-python3.13-secretstorage-3.5.0
         /nix/store/pz9a73y6qr90lphhh6afv1y54cxhza93-python3.13-secretstorage-3.5.0-dist
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mc7zr6qkcgrck3hpx10d46b95nii4ki4-yt-dlp-2026.02.21.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8k9iaav8g671xd572iy590lfi0sl5gby-yt-dlp-2026.02.21-dist
         /nix/store/zkw6lib4clm73biyng2qibwz04qjdz79-yt-dlp-2026.02.21
error: Cannot build '/nix/store/pm6yhfim0zl8p10mnc1l671vnbymzgxj-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/irybmzwxpsahkp3w8664s7rbvgcgxlx2-home-manager-applications
error: Cannot build '/nix/store/dqihz9sa5s62siiwnmhbc4q4nxwprk0w-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4v4fbhnfwsr7d5s47rfkbpcxjsr8jf9j-home-manager-fonts
error: Cannot build '/nix/store/3lgsqkvd9pxiksky6444yaixy9wkw0b9-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nxq0aqg2vb80aqvnxpazd75krx04yj2a-home-manager-path
error: Cannot build '/nix/store/qpcvl7fjmz3mjgy9srf5y5x63a6f6akr-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y4x0sc6c0g338skmzzb03yahyhnch3b2-activation-script
error: Cannot build '/nix/store/rp0gvd3h7p6c8s1a85mpl7p2g97s83g3-hm_LibraryFonts.homemanagerfontsversion.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w6g3gxz1nzs5r535wxszfqyy5k712p1l-hm_LibraryFonts.homemanagerfontsversion
error: Cannot build '/nix/store/zcj6bsm4lb3r3f5pmgvc2v5zgki0sq0j-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yfz13xbzxfnzqgsii9j9has6dwhw0jvh-home-manager-generation
┏━ 10 Errors:
 ⋮
┃        > Finished executing pythonRuntimeDepsCheck
┃        > Running phase: installPhase
┃        > Executing pypaInstallPhase
┃        > Successfully installed jeepney-0.9.0-py3-none-any.whl
┃        > Finished executing pypaInstallPhase
┃        > Running phase: pythonOutputDistPhase
┃        > Executing pythonOutputDistPhase
┃        > Finished executing pythonOutputDistPhase
┃        > Running phase: fixupPhase
┃        > checking for references to /nix/var/nix/builds/nix-44372-4140626429/ in /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9...
┃        > patching script interpreter paths in /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9
┃        > stripping (with command strip and flags -S) in  /nix/store/mc1jkzbf2ki3xhrlvx7hqyhwfv9q86j4-python3.13-jeepney-0.9/lib
┃        > checking for references to /nix/var/nix/builds/nix-44372-4140626429/ in /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist...
┃        > patching script interpreter paths in /nix/store/3r5svdax686yjrqi9fc2gjp45b86zwbv-python3.13-jeepney-0.9-dist
┃        > Executing pythonRemoveTestsDir
┃        > Finished executing pythonRemoveTestsDir
┃        > Running phase: installCheckPhase
┃        > dbus-daemon[44792]: Failed to start message bus: launchd's environment variable DBUS_LAUNCHD_SESSION_BUS_SOCKET is empty, but should contain a socket path.
┃        >
┃        > dbus-run-session: EOF reading address from bus daemon
┃        For full logs, run:
┃          nix log /nix/store/676svfcmnsjpcz0pi186yx7528k2b707-python3.13-jeepney-0.9.drv
```

### Additional context

Encountered the issue while building the latest yt-dlp.

### System metadata

➜  home-manager git:(main) ✗ nix-shell -p nix-info --run "nix-info -m"
these 63 paths will be fetched (167.9 MiB download, 1.3 GiB unpacked):
  /nix/store/9h1l6sxvvcrbdh44lgfg48dn52lp2vv4-DarwinTools-1
  /nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4
  /nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3
  /nix/store/pbimwi0b1n39vvv2m0b6j1yybl3nllin-bash-interactive-5.3p3
  /nix/store/h45yl9g5fnklbxxj7scxz7j37018f2ni-bzip2-1.0.8
  /nix/store/8vr957c4bdyvzppa07205az7mm763lg5-bzip2-1.0.8-bin
  /nix/store/l3aa76z37iyb08pd93p66jvh30dsgpnv-cctools-1010.6
  /nix/store/6c03paqv5a7g8x6bqzfsqnkc8w5mam47-cctools-1010.6-libtool
  /nix/store/l9zswzv12g2mfdbj7ra35cxm0rjnh56s-cctools-binutils-darwin-1010.6
  /nix/store/76kzmz2fmg9c6wakj4wifc7zgbqld3ab-cctools-binutils-darwin-wrapper-1010.6
  /nix/store/ywx0xix8cck7g3kvlnbh51lhwxh5xvqm-clang-21.1.7
  /nix/store/5rspiln546gwqdad0q6pjfbb16g9ajjb-clang-21.1.7-lib
  /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7
  /nix/store/h7iad53xdwnj42chv73b1nngvbjfma83-compiler-rt-libc-21.1.7
  /nix/store/nrjilzbs2bv9kw6ghsv3a53ah3fihnsa-compiler-rt-libc-21.1.7-dev
  /nix/store/l60153ymb6kdnavlpaghi7h5fz7gh7iw-coreutils-9.8
  /nix/store/c0mg05jpic2vs8vm75dgm618kpn1034k-cups-headers-2.4.16
  /nix/store/4qz030vyw95fyhg30sjakrn6xbr7gnnf-diffutils-3.12
  /nix/store/nnd5xfaqc8inzzd568f5za0gmyiqjmcc-ed-1.22.2
  /nix/store/lm00g5r49j5qz9dj6cmpbnvf1pdpd174-expand-response-params
  /nix/store/6cp9fznk8nfjy4iwjbc549dkgpdh2sb0-file-5.45
  /nix/store/9mq7iqjv8mwpx6pmk2frkcnb5fnaphna-findutils-4.10.0
  /nix/store/pgz4cmapj3nq9vg4fyjqgaa7bayfdrr3-gawk-5.3.2
  /nix/store/axw3iz1kfaq6nir6jj1vk5a0g1nfg0wk-gettext-0.25.1
  /nix/store/c3pfhyhy0hyhff79slz8js78gv2zrg27-gmp-with-cxx-6.3.0
  /nix/store/2qwdi6ck5svyhn9z5p2dnas89myyghzq-gnu-config-2024-01-01
  /nix/store/k2y0040hinbk3a2jj5ppy2dp2bpy9nw3-gnugrep-3.12
  /nix/store/p15ia8pn2wxzdqaf07nrwdspfwsyrzyn-gnumake-4.4.1
  /nix/store/cqpmyipcm6s84na6fkvkzknmz87igljr-gnused-4.9
  /nix/store/n8zq31kl0x63sg14yzi38wd15alk62lc-gnutar-1.35
  /nix/store/z3pv1x994s4i32jcd93fh3nxhxpf9b35-gzip-1.14
  /nix/store/av687v2fgr921407js46p31q1hhnwr43-ld64-954.16
  /nix/store/d7ciqa940vdz8syw6w4xnzi632ff39m8-ld64-954.16-lib
  /nix/store/qxb493fs3srs8zmbjddrdgrr17km6cq4-libSystem-B
  /nix/store/5mhwf4lq5sjl102jk850i6a18al4x0jp-libcxx-19.1.2+apple-sdk-15.5
  /nix/store/n8ylivq3rz4dai1yfrf71xqc2fyvwrcn-libffi-40
  /nix/store/6nmmi317rg2bnybndbgc944dpg5cnl5a-libiconv-109.100.2
  /nix/store/bcfx704y6djv6swz229kjz76xy9gj6rq-libiconv-109.100.2-dev
  /nix/store/lgcr7kswpb1hap1vsjwrzzcqjks0xal6-libresolv-91
  /nix/store/dd1xykdpii1i5wsw0f3ajmw3zybxbgpi-libresolv-91-dev
  /nix/store/0x1fcnqb9lf6x3vcn53rxn7ijv7skg7y-libsbuf-14.1.0
  /nix/store/nx49qaz3vv1s2p0gdjr610f3lzsjjqff-libsbuf-14.1.0-dev
  /nix/store/fq0jizzyjkilz0rj3kvc1hskc7ry84ds-libutil-72
  /nix/store/48r5zq08j370snpb43x83il9pikmxn02-libxml2-2.15.1
  /nix/store/8jcsz001nskhcn9q79jx08ka929snc4q-llvm-21.1.7
  /nix/store/wpidnlc13l6j0cfpdbwzmg77w4w5g374-llvm-21.1.7-lib
  /nix/store/f8am9q9vq078lylgwdvbih0iixl6anam-locale-118
  /nix/store/2psri31isi8j82yba2s3yj9p7vkk5vqn-ncurses-6.5
  /nix/store/ijcp7mab798rhwrfly1vgjzp8nx566c9-ncurses-6.5-dev
  /nix/store/bkmf9806930bvkmc53n2yfjs3j7lpwqr-ncurses-6.5-man
  /nix/store/315wff18i97ykqgpd4fbx28d8vkh00g7-nix-info
  /nix/store/5ffn4pdw6mvabzrrlss7k3gabnqw2f9g-openssl-3.6.0
  /nix/store/fm2dw9pdvwgpx5kryqhbx8fqfjq8six0-patch-2.8
  /nix/store/x9l8fiq1y4q3cx1y4j27y8ic6gyw2p7n-pcre2-10.46
  /nix/store/j8y9ijyvz3qly9vg6nvhdjzhgxw8gpnf-readline-8.3p1
  /nix/store/cn3gmrrjdwv3b7fz0iwvlzki416alr5m-stdenv-darwin
  /nix/store/r6fzmnq27xy5lqzzcwjqxnb4izkjhry8-update-autotools-gnu-config-scripts-hook
  /nix/store/rs6zrmg8pxn79yss47a6lnc7bwksihvg-xar-minimal-501-lib
  /nix/store/7dlizq8jzic4x4qpysldasv1g6fnqacn-xcbuild-0.1.1-unstable-2019-11-20
  /nix/store/7vipar4kaqlmq0ddlh2y127x38ccvrgj-xcbuild-0.1.1-unstable-2019-11-20-xcrun
  /nix/store/1v4r6vyqni3vyhbsbvcgnffn3m0kb5aw-xz-5.8.1
  /nix/store/g3ynv50p3sz2jgz2zv9gjbxs9alcknyx-xz-5.8.1-bin
  /nix/store/2m8z1qbn9ixxr1cmw9k9bzbcry5y2rwm-zlib-1.3.1
copying path '/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3' from 'https://cache.nixos.org'...
copying path '/nix/store/9h1l6sxvvcrbdh44lgfg48dn52lp2vv4-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/pgz4cmapj3nq9vg4fyjqgaa7bayfdrr3-gawk-5.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cqpmyipcm6s84na6fkvkzknmz87igljr-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/6nmmi317rg2bnybndbgc944dpg5cnl5a-libiconv-109.100.2' from 'https://cache.nixos.org'...
copying path '/nix/store/f8am9q9vq078lylgwdvbih0iixl6anam-locale-118' from 'https://cache.nixos.org'...
copying path '/nix/store/2psri31isi8j82yba2s3yj9p7vkk5vqn-ncurses-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/h45yl9g5fnklbxxj7scxz7j37018f2ni-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/h7iad53xdwnj42chv73b1nngvbjfma83-compiler-rt-libc-21.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/c0mg05jpic2vs8vm75dgm618kpn1034k-cups-headers-2.4.16' from 'https://cache.nixos.org'...
copying path '/nix/store/c3pfhyhy0hyhff79slz8js78gv2zrg27-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lm00g5r49j5qz9dj6cmpbnvf1pdpd174-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/qxb493fs3srs8zmbjddrdgrr17km6cq4-libSystem-B' from 'https://cache.nixos.org'...
copying path '/nix/store/5mhwf4lq5sjl102jk850i6a18al4x0jp-libcxx-19.1.2+apple-sdk-15.5' from 'https://cache.nixos.org'...
copying path '/nix/store/fq0jizzyjkilz0rj3kvc1hskc7ry84ds-libutil-72' from 'https://cache.nixos.org'...
copying path '/nix/store/x9l8fiq1y4q3cx1y4j27y8ic6gyw2p7n-pcre2-10.46' from 'https://cache.nixos.org'...
copying path '/nix/store/n8ylivq3rz4dai1yfrf71xqc2fyvwrcn-libffi-40' from 'https://cache.nixos.org'...
copying path '/nix/store/lgcr7kswpb1hap1vsjwrzzcqjks0xal6-libresolv-91' from 'https://cache.nixos.org'...
copying path '/nix/store/0x1fcnqb9lf6x3vcn53rxn7ijv7skg7y-libsbuf-14.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5ffn4pdw6mvabzrrlss7k3gabnqw2f9g-openssl-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bkmf9806930bvkmc53n2yfjs3j7lpwqr-ncurses-6.5-man' from 'https://cache.nixos.org'...
copying path '/nix/store/8vr957c4bdyvzppa07205az7mm763lg5-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/1v4r6vyqni3vyhbsbvcgnffn3m0kb5aw-xz-5.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2m8z1qbn9ixxr1cmw9k9bzbcry5y2rwm-zlib-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nx49qaz3vv1s2p0gdjr610f3lzsjjqff-libsbuf-14.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l60153ymb6kdnavlpaghi7h5fz7gh7iw-coreutils-9.8' from 'https://cache.nixos.org'...
copying path '/nix/store/dd1xykdpii1i5wsw0f3ajmw3zybxbgpi-libresolv-91-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g3ynv50p3sz2jgz2zv9gjbxs9alcknyx-xz-5.8.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6cp9fznk8nfjy4iwjbc549dkgpdh2sb0-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/4qz030vyw95fyhg30sjakrn6xbr7gnnf-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/9mq7iqjv8mwpx6pmk2frkcnb5fnaphna-findutils-4.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nnd5xfaqc8inzzd568f5za0gmyiqjmcc-ed-1.22.2' from 'https://cache.nixos.org'...
copying path '/nix/store/z3pv1x994s4i32jcd93fh3nxhxpf9b35-gzip-1.14' from 'https://cache.nixos.org'...
copying path '/nix/store/k2y0040hinbk3a2jj5ppy2dp2bpy9nw3-gnugrep-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/2qwdi6ck5svyhn9z5p2dnas89myyghzq-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/r6fzmnq27xy5lqzzcwjqxnb4izkjhry8-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/fm2dw9pdvwgpx5kryqhbx8fqfjq8six0-patch-2.8' from 'https://cache.nixos.org'...
copying path '/nix/store/d7ciqa940vdz8syw6w4xnzi632ff39m8-ld64-954.16-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nrjilzbs2bv9kw6ghsv3a53ah3fihnsa-compiler-rt-libc-21.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/axw3iz1kfaq6nir6jj1vk5a0g1nfg0wk-gettext-0.25.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bcfx704y6djv6swz229kjz76xy9gj6rq-libiconv-109.100.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/48r5zq08j370snpb43x83il9pikmxn02-libxml2-2.15.1' from 'https://cache.nixos.org'...
copying path '/nix/store/wpidnlc13l6j0cfpdbwzmg77w4w5g374-llvm-21.1.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/rs6zrmg8pxn79yss47a6lnc7bwksihvg-xar-minimal-501-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/7dlizq8jzic4x4qpysldasv1g6fnqacn-xcbuild-0.1.1-unstable-2019-11-20' from 'https://cache.nixos.org'...
copying path '/nix/store/ijcp7mab798rhwrfly1vgjzp8nx566c9-ncurses-6.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/j8y9ijyvz3qly9vg6nvhdjzhgxw8gpnf-readline-8.3p1' from 'https://cache.nixos.org'...
copying path '/nix/store/7vipar4kaqlmq0ddlh2y127x38ccvrgj-xcbuild-0.1.1-unstable-2019-11-20-xcrun' from 'https://cache.nixos.org'...
copying path '/nix/store/pbimwi0b1n39vvv2m0b6j1yybl3nllin-bash-interactive-5.3p3' from 'https://cache.nixos.org'...
copying path '/nix/store/p15ia8pn2wxzdqaf07nrwdspfwsyrzyn-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n8zq31kl0x63sg14yzi38wd15alk62lc-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/315wff18i97ykqgpd4fbx28d8vkh00g7-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/5rspiln546gwqdad0q6pjfbb16g9ajjb-clang-21.1.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/av687v2fgr921407js46p31q1hhnwr43-ld64-954.16' from 'https://cache.nixos.org'...
copying path '/nix/store/8jcsz001nskhcn9q79jx08ka929snc4q-llvm-21.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/6c03paqv5a7g8x6bqzfsqnkc8w5mam47-cctools-1010.6-libtool' from 'https://cache.nixos.org'...
copying path '/nix/store/l3aa76z37iyb08pd93p66jvh30dsgpnv-cctools-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ywx0xix8cck7g3kvlnbh51lhwxh5xvqm-clang-21.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/l9zswzv12g2mfdbj7ra35cxm0rjnh56s-cctools-binutils-darwin-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4' from 'https://cache.nixos.org'...
copying path '/nix/store/76kzmz2fmg9c6wakj4wifc7zgbqld3ab-cctools-binutils-darwin-wrapper-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/cn3gmrrjdwv3b7fz0iwvlzki416alr5m-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/q6vv270s2fjnlci7ixhbfbkvkb8awcfw-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@dotlambda (python313Packages.jeepney)

@SuperSandro2000 @FlameFlag (yt-dlp)
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493775
