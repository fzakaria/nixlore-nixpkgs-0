From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cuda_compat: failed to build after nixpkgs update
Date: Wed, 05 Nov 2025 11:51:31 +0000
Message-ID: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Greetings.

My NixOS rebuild is failing after updating my nixpkgs input to commit revision 12c1f0253aa9a54fdf8ec8aecaafada64a111e24.

Error: variable $src or $srcs should point to the source

The failure occurs within the derivation for cuda_compat. I am running on an x86_64 system, and I'm unsure why this package, which is associated with aarch64, is now in my dependency closure. My hostPlatform is x86_64.

### Steps to reproduce

1. `export NIXPKGS_ALLOW_UNFREE=1`
2. `nix build nixpkgs#cudaPackages_12_8.cuda_compat --impure`
```shell
Package ‘cuda_compat-12.8.39468522’ in is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-linux"
         package.meta.platforms = [
           "aarch64-linux"
         ]
         package.meta.badPlatforms = [
           "aarch64-linux"
         ]
```
3. `export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`
4. `nix build nixpkgs#cudaPackages_12_8.cuda_compat --impure`
```shell
       last 7 log lines:
       > structuredAttrs is enabled
       > Sourcing auto-add-driver-runpath-hook
       > Using autoAddDriverRunpath
       > Sourcing fix-elf-files.sh
       > Sourcing mark-for-cudatoolkit-root-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
```
### Expected behaviour

Cuda_compat shouldn't be even in my dependency tree at all?

### Screenshots

_No response_

### Relevant log output

Build Log
```shell
these 167 derivations will be built:
  /nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv
  /nix/store/v1r1bbx2dycs61hb4wmwkmvg2ih20my3-auto-add-cuda-compat-runpath-hook.drv
  /nix/store/1x4xg5bwxi62rgasppgz2r6c4l79vqxc-cuda12.8-cuda_nvcc-12.8.93.drv
  /nix/store/82dqbnbb2a8b1ib85m69jgp2abkifgy4-cuda12.8-libcufft-11.3.3.83.drv
  /nix/store/ly77jw3cr8h3q49bnnbrsxsbjwvgkk3n-cuda12.8-cuda_cccl-12.8.90.drv
  /nix/store/8icf33v53k54m3pj3sb7ab4l4yzfnrfr-cuda12.8-cuda_cudart-12.8.90.drv
  /nix/store/ix9mp861snix58ji6n59n87bf02i8zli-cuda12.8-libcublas-12.8.4.1.drv
  /nix/store/xsmw5wjm5daabsjr6y55v2xbaxipp86z-cuda12.8-libnpp-12.3.3.100.drv
  /nix/store/vvvizjvfizvz1wxgg6phqpsq7dhi7548-opencv-4.12.0.drv
  /nix/store/igqrmdjalyg458k0gispxdris3m1fdf7-python3.13-pillow-heif-1.1.0.drv
  /nix/store/0dly3ahbrqs3x5yn9mnnnw32n93jv7ci-python3.13-imageio-2.37.1.drv
  /nix/store/fcc18dwa7j7i6h85k2phga5hd0556jk6-hwloc-2.12.2.drv
  /nix/store/n387cvxflxx1ldnxzykdqh90cbq73sdh-onetbb-2022.2.0.drv
  /nix/store/pxz723n5swdh0awhyyq5025jspwz3f48-libblake3-1.8.2.drv
  /nix/store/0f6a4hikaspi8da5fgjjzp246spjlyb2-nix-2.28.5.drv
  /nix/store/3fn34ncgzd2l4fwfgk26qplr59mmgsiw-cuda12.8-cuda_nvrtc-12.8.93.drv
  /nix/store/5qpih0n6f9hj3h7w1995ai3sirnfljxn-cuda12.8-libcufile-1.13.1.3.drv
  /nix/store/78p4bbnl6bsi59qspm73v5w9vmaxsr9m-cuda12.8-libcusparse_lt-0.8.1.1.drv
  /nix/store/5khnncr4275k0dyly0jg31sxz2m8ygxk-cuda12.8-libnvjitlink-12.8.93.drv
  /nix/store/d5nvbm0q8p020mbg56ak8dab8qc8ap3a-cuda12.8-libcusparse-12.5.8.93.drv
  /nix/store/2s6kq31fzlpli5gsv011vw2pzld0isv9-0002-nvidia-driver-short-circuit-before-ldconfig.patch.drv
  /nix/store/44cbrj5824a2q3gi30w4iyqhg95g7yxc-0004-nvidia-allow-static-ptxas-path.patch.drv
  /nix/store/cy0qd52hfdpxm4ganxmvklslkb1gzgyz-0003-nvidia-cudart-a-systempath.patch.drv
  /nix/store/h7bznjqq87pn0nc9nawwz2zb73di1bak-cuda12.8-cuda_cuobjdump-12.8.90.drv
  /nix/store/mkrsm1ss1frxa20x82msdi4cbz9n53z8-cuda12.8-cuda_cupti-12.8.90.drv
  /nix/store/y8rd9n90p6r4vwdihcd9jav3v3cykdsr-cuda12.8-cuda_nvdisasm-12.8.90.drv
  /nix/store/dprdldxxnzyh1mbm40ss0wrs29sknqxg-python3.13-triton-3.4.0.drv
  /nix/store/dwm45vd22s6qnvp1gr668hbkzjd31sca-cuda12.8-nccl-2.28.7-1.drv
  /nix/store/ihsaq4zg2qbym7anjvhy56h9ik69n6yz-cuda12.8-cudnn-9.13.0.50.drv
  /nix/store/mg4dgjf1r5hhph555svndd1hylw0ghj4-cuda12.8-cuda_profiler_api-12.8.90.drv
  /nix/store/jwv5nqfxr0v3dkwj97djv9308i92gyib-magma-2.9.0.drv
  /nix/store/krf4wdxqw9hhil8n99y6hc73zmzdaq3a-cuda12.8-cuda_nvml_dev-12.8.90.drv
  /nix/store/mx5b5413v7d0ik4w33abpgrzcfbgdik4-cuda12.8-cuda_nvtx-12.8.90.drv
  /nix/store/nlgrc6rqb0wnm97zg8dbxspnvkv36dfg-cuda12.8-libcusolver-11.7.3.90.drv
  /nix/store/skdlglfli6as8f0whsqlhmkhvwzq8svh-cuda12.8-libcurand-10.3.9.90.drv
  /nix/store/6cnf90i584y855yys13bn9dcg4a5gblm-python3.13-torch-2.9.0.drv
  /nix/store/xrk2m3kdv8w9w94z4iqvx3pqagb8z6g3-python3.13-torchmetrics-1.8.2.drv
  /nix/store/v0p48r4bhkf7j90q5r0k55mppc8asqg1-python3.13-pytorch-lightning-2.5.5.drv
  /nix/store/0k9cyckr4vql88la95d9whjg9y4ydhhv-python3.13-lightning-2.5.5.drv
  /nix/store/0nsvgpcblqm1lgxzh41l3nyqc1f3j80g-python3.13-scikit-image-0.25.2.drv
  /nix/store/10zb7dcqnwkla30za5qk1mbghaslg84l-cuda12.8-cuda_cuxxfilt-12.8.90.drv
  /nix/store/w088r1spcwpvkx3bvrg7d39lq024i5mq-nix-util-2.31.2.drv
  /nix/store/7vl2k5s0v22wv4j01p8765nnzhbqji7b-nix-store-2.31.2.drv
  /nix/store/if1wwwwijf12lr2qjl9widpz3ghcd2yv-nix-util-c-2.31.2.drv
  /nix/store/bwqpj7n62sdy9ryx8qm6j50hdfiyx4kj-nix-store-c-2.31.2.drv
  /nix/store/k3i1abf9w6v6hmi94nq36xy6mhy3kjxf-nix-fetchers-2.31.2.drv
  /nix/store/zbr1xqr1rrvyfcvk6chdqqc9xjnqhni9-nix-expr-2.31.2.drv
  /nix/store/zxk4pzj61247s6dsksam9jcbnpml37gc-nix-main-2.31.2.drv
  /nix/store/2i7cn5c5dbhb1xizyhgbhwsi97aba5dx-nix-main-c-2.31.2.drv
  /nix/store/kixqx1x1zjnbasjrlzrv7va7j6jsnax2-nix-expr-c-2.31.2.drv
  /nix/store/5l5pfq5c5j657y5dpsvqyrirp4d3vhsh-nix-fetchers-c-2.31.2.drv
  /nix/store/zviqmpkdfbyfjwkjphsrvyms83n66sz0-nix-flake-2.31.2.drv
  /nix/store/6nxh8aj35x55n5ifqqzvlhi4pcmk07ih-nix-flake-c-2.31.2.drv
  /nix/store/psv6g70qvs69ny05vh66nfimhhx1ynir-nix-util-test-support-2.31.2.drv
  /nix/store/wgsdc8in9y8hzy8xydlb9ddymjx8yvip-nix-store-test-support-2.31.2.drv
  /nix/store/si0zyxiiisr20582fcxhrz3kfy9fa3ln-nix-util-test-support-2.31.2.drv
  /nix/store/x5jfb44jla86j8w5ir6x136bgba77c0q-nix-flake-tests-2.31.2.drv
  /nix/store/3x7390xwynjbaghsfyw8cxf60iyhya5p-nix-flake-tests-run.drv
  /nix/store/pi0bsvrh0yf74ra3mn77jfj1x8y690xw-nix-store-tests-2.31.2.drv
  /nix/store/4g1bm8cayb9r8fc48h9whchbvlbf87wk-nix-store-tests-run.drv
  /nix/store/v35h6hvahqmch84z523alhmdmvwd7zkm-nix-cmd-2.31.2.drv
  /nix/store/spshslz36pvwiz63jib02rd6ms4yd8p6-nix-2.31.2.drv
  /nix/store/5knsvi5k0y8mwzq2v8g8h6rzfw7sxx8p-nix-manual-2.31.2.drv
  /nix/store/7rvhvhyxd5q6i97gr2azn7a6j50cwwd2-nix-expr-tests-2.31.2.drv
  /nix/store/5vlx73mxfl26r64ksxizq458yvq0m1fd-nix-expr-tests-run.drv
  /nix/store/gxmchv0sjb973l2zi326qbldilikzk5w-nix-perl-2.31.2.drv
  /nix/store/dsjpjlvxxjnj2ha1kiiqlslrv2a36l29-nix-fetchers-tests-2.31.2.drv
  /nix/store/jwjd3r0a3hx6xh7mm37qy4bmpd1w9n0q-nix-fetchers-tests-run.drv
  /nix/store/vrqnx42ibvp29702gqxzk4d32v3ns46l-nix-util-tests-2.31.2.drv
  /nix/store/lhw31awkk2ajiy37gsf6cqy3hpm1pjsm-nix-util-tests-run.drv
  /nix/store/q0wx93hmwx9wl6fk719b8zwrcmizalmq-nix-functional-tests-2.31.2.drv
  /nix/store/rj0sn4mn7149h4xj0rlh5500zp0vnqwa-nix-2.31.2.drv
  /nix/store/11j46vvjqskrnd51zqxpz33566lbpjnj-nil-2025-06-13.drv
  /nix/store/bm457b10dx9c0p7avziyca2n8sbym5p3-lazy-options.json.drv
  /nix/store/1wk2qfn912r40a6sw4pggq4xvfla9sin-options.json.drv
  /nix/store/8baplycwqncmgfcshzqivqsqw18g4flp-nvf-init.lua.drv
  /nix/store/20c41rhbghfvdrc3akyiwbcflklcvd3d-nvf-print-config-path.drv
  /nix/store/62i2c0q9bkw6cr7707bcs9m3rvpb6935-python3.13-iopath-0.1.10.drv
  /nix/store/21bqvjbapsjrpikn1ljnabkx82rd3qhm-python3.13-fvcore-0.1.5.post20221221.drv
  /nix/store/8s6zp845b8blm34m40df95avrn3i2abb-cuda12.8-cudnn-frontend-1.9.0.drv
  /nix/store/b9wkm34bjg8kk0fmzgsnddvvhwg0mbww-onnxruntime-1.22.2.drv
  /nix/store/35piwil3p2as26rgj1a9c9nr7n3m2bbc-python3.13-onnxruntime-1.22.2.drv
  /nix/store/mna8pyzpnaarjzkh0537yym943mb1a6v-firefox-unwrapped-144.0.2.drv
  /nix/store/5iw4rk71pygvpp4m165d5300krrmzb4c-firefox-144.0.2.drv
  /nix/store/vavklyh9vdcvp77yaqi0dsjwabc4fmrd-opencv-4.12.0.drv
  /nix/store/xxj52barx31pghmgs1n5xhhzpr53l3hz-frei0r-plugins-2.4.0.drv
  /nix/store/phlccih7qiig8mhdg9q3f4ki6gqdh31n-ffmpeg-full-7.1.1.drv
  /nix/store/gqgjwp4mkhhzvgd3km6h2qdai7jk7akb-comma-2.3.3.drv
  /nix/store/pv815z3fhh1ly1lvd8jlqhzjjsm7wy3v-comma-with-db-2.3.3.drv
  /nix/store/sw8xhasygj7v4fvbhx0hxgyh81dqywvg-python3.13-torchvision-0.24.0.drv
  /nix/store/drarh72ksk5vdpgnsz0sax6gh3bz64c8-python3.13-tensorboardx-2.6.2.2.drv
  /nix/store/n71r6gnn6rqr3r6ig5syhj69dh3m1b8l-python3.13-pysilero-vad-2.1.1.drv
  /nix/store/5a1gh6g6ywmg81shkrl2np8jq4n46vbf-python3.13-plotly-6.3.1.drv
  /nix/store/hdggkq8q5bcscay6wv75hp89affwgbmc-python3.13-optuna-4.5.0.drv
  /nix/store/v26b8lybyxzyd3fjfm2hcvanxkmclvyg-cuda_path.patch.drv
  /nix/store/sz5q5az7pcgmhbmln0kpg51lwwbk43k9-python3.13-numba-0.62.0.drv
  /nix/store/mqx7x1way1jic9w13lswp5zi6xmirjmy-python3.13-resampy-0.4.3.drv
  /nix/store/vsmdqvcdr1lwn4i08rxggfmf676qfyhm-python3.13-librosa-0.11.0.drv
  /nix/store/ar86gd5a8pvwm6a4a2ynphv56c4c9p12-piper-tts-1.3.0.drv
  /nix/store/qlizmrk3r5332a5sjv21lc31ws6irznr-calibre-8.13.0.drv
  /nix/store/x4368y8is7dwn2gydiy8ysxip9al491g-nix-du-1.2.3.drv
  /nix/store/kc7shr71gw4ijlb52rvcc18r8p644rlg-home-manager-path.drv
  /nix/store/38lvdzxsz1mvq8pzj7zryrdk2ix00cad-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/3lya8yhcilrzrz0ybf0fc69iij5gd9mk-user-environment.drv
  /nix/store/3m4cdrma4h6vnnnijwkxr83v8dp31pdb-cuda12.8-cuda_gdb-12.8.90.drv
  /nix/store/4bwl1dgbf5d9vqd0ra4s5xb0c4n09m1s-nixos-configuration-reference-manpage.drv
  /nix/store/8lhx1q4c7aziwfamg97dc2y2i4l20kf8-appimage-run-fhsenv-rootfs.drv
  /nix/store/sicbyn5j1m0cqfvgw1wq39n43miymmpl-appimage-run-bwrap.drv
  /nix/store/hcv4r6iy27pfwb4knhva0jsycirwqpvr-appimage-run.drv
  /nix/store/4pk35vhykkrp25ghazxl0d1hn5nrlkzb-nixos-tmpfiles.d.drv
  /nix/store/5l7iz05kkgwdknfqqas3lkiqv3rpp7s3-firefox-144.0.2-fish-completions.drv
  /nix/store/82ds390ph18znkz4ljdymmwy9xw82pma-nix-index-0.1.9.drv
  /nix/store/q8xx5a1rpklzrq9m2rhm1qqfkan6a6kk-cuda12.8-cuda_nvprune-12.8.90.drv
  /nix/store/zzd2pal0z18slh1lb9ydrjam08yz9pn2-cuda12.8-cuda_sanitizer_api-12.8.93.drv
  /nix/store/ywzl58mj629d955bbbms644mnb4sih4w-cuda-merged-12.8.drv
  /nix/store/jpaf5k8ii0v2pawa4f3a3b2mr407959v-nvtop-3.2.0.drv
  /nix/store/x0yzmjmha5mw8y070d6jzv9ksx1ymsxr-thunderbird-unwrapped-144.0.1.drv
  /nix/store/hjnxyafwlbvjkl737bpa5pb9flq7xrpd-thunderbird-144.0.1.drv
  /nix/store/l581nqvr6ffkrwbwzc13a1yskdkcqasr-firejail-wrapped-binaries.drv
  /nix/store/mkfw5y0rz9cikas9nyhc7dxa9cmf1p03-nixos-option.drv
  /nix/store/p5zgc1ah4lbg78yhhg6220db2xgbdzgi-comma-2.3.3.drv
  /nix/store/i27yh7024dql80b9i4am2h553pq35dnn-init.lua.drv
  /nix/store/b3a6abljhna1vgg4v9fxp6cq88dr2l8h-init.lua.drv
  /nix/store/zbz6fbvsrcd50sxrambp6c93bsvb2xg1-mnw-configDir.drv
  /nix/store/i7hgil6rl92407ybbbcx50k4ccrxcham-mnw-0.11.4.drv
  /nix/store/m3b7r9agp0fpd30s8arckcjf3yrh0vam-nvf-print-config.drv
  /nix/store/vzg48y4kq4hdmf6239irh9za6jr6vzdw-nvf-with-helpers.drv
  /nix/store/fagcxrk92k2zq1spl2jm24hrkll4lr4z-system-path.drv
  /nix/store/kbvv11yjqm7v6xwdh35p2csk1znqvvak-dbus-1.drv
  /nix/store/h6q5b7774yvi26lhi91vyyx52k6wlnyl-X-Restart-Triggers-dbus-broker.drv
  /nix/store/85w4mna5d1z6vfnaynhpr7xifnb4dcxa-unit-dbus-broker.service.drv
  /nix/store/8bch4xz8bzpv92fh6lfdigx8sa9y6jnf-search.json.mozlz4.drv
  /nix/store/8gfrk58acdn30sw1i2jkgmv4czirf1nn-mozilla-native-messaging-hosts.drv
  /nix/store/lv9mci4dqpkwlwv2j651sy1jr0w88i42-man-paths.drv
  /nix/store/8wnhh9ssdl256mw0p6vc6fmv9mgja5rj-man-cache.drv
  /nix/store/9aznqmsnmy6nbbk5p6qcfg05fxivriya-etc-man_db.conf.drv
  /nix/store/z6gpg99sm91jlfzfy5if1yjh6b2khj60-X-Restart-Triggers-polkit.drv
  /nix/store/gp1811ab100as6pfh8rmm7hf1j5z1zqa-unit-polkit.service.drv
  /nix/store/h7x1k3klsswln5gn370iyi8nswfd7a9v-unit-accounts-daemon.service.drv
  /nix/store/cgicjp80qs6vd8ff8xmsxxs1sgb77da4-comma-with-db-2.3.3-fish-completions.drv
  /nix/store/cz7mp466z289crh85fcfq4vwk022pwhp-nix-du-1.2.3-fish-completions.drv
  /nix/store/hv7d3spc9hwxaslwmvxi9xmbhdhc1qwz-ffmpeg-full-7.1.1-fish-completions.drv
  /nix/store/vp41kyax9daa6j124qhp25iy7bhh4izr-calibre-8.13.0-fish-completions.drv
  /nix/store/qglyfc12rgk0bsdicyqbf2k9d6j0zjaw-man-paths.drv
  /nix/store/i0lv1ms6fjw1bzskg1l4pq8zc620208f-man-cache.drv
  /nix/store/f5qfxk158qjl4dp4hbm6jj5lqd468kyx-hm_.manpath.drv
  /nix/store/kpvkm6n485m1ygfll0w5k2d8ss2frzkw-veilfear-fish-completions.drv
  /nix/store/hzy1vayr89apq01gmy5lfyy1wgk7xf9i-prologue.sh.drv
  /nix/store/vjaj2cgw1yhklcj2i9jbiiyynpbhcmhv-nix-direnv-3.1.0.drv
  /nix/store/xsgx15cali2wia7dg27jlyqqk8n794cn-home-manager-files.drv
  /nix/store/rv8jafkd37sdp6gfdchqr3prphw0hqpz-home-manager-generation.drv
  /nix/store/iv62vgywbhi28bcvvkk53h5234p01hy1-unit-home-manager-veilfear.service.drv
  /nix/store/v6vlg6c16g3hadnlvyhwr232r4l9cbrj-tmpfiles.d.drv
  /nix/store/x0q1zn2969ic51axqql02l1xvhfza5d5-X-Restart-Triggers-systemd-tmpfiles-resetup.drv
  /nix/store/jlhszx77gry4zxha94q5ignpchkygjp5-unit-systemd-tmpfiles-resetup.service.drv
  /nix/store/q256n1n122gavan2x8wfzc6xqa3c5f02-X-Restart-Triggers-systemd-binfmt.drv
  /nix/store/yki5z0zgqzgklzv8d7ypc700dggjzy2y-unit-systemd-binfmt.service.drv
  /nix/store/9r2ahfwrj9id6ddhmhj97cbasnq25idx-system-units.drv
  /nix/store/ygfc35ypq5gyjczz6fmy0rlgsvrmdklp-unit-dbus-broker.service.drv
  /nix/store/g4m4xifjrzi08pnky1pgry6zdy0486xx-user-units.drv
  /nix/store/y5sgbyds6lq0435b3b01gkjas30xvwf4-nixos-rebuild.drv
  /nix/store/rnkp3jiln2bwn65cbmpv9kbkil29ixpf-sudoers-in.drv
  /nix/store/vb0g8islk8rsy5gxiflphhkakh2flnv9-sudoers.drv
  /nix/store/xa0gk8cz693am505bz2nwr3sdh1q56mb-etc-bashrc.drv
  /nix/store/yrfqgpv253xhiify94x7vzz8y4xd2zar-etc-zshrc.drv
  /nix/store/cs2jhvn8hmcmba2vw13szl8d6zqrzcmj-etc.drv
  /nix/store/ffi2464v0s07zr1yim94aqxrgjgmvs2h-nixos-system-Nix-graphical-workstation-25.11.20251105.dirty.drv
cuda12.8-cuda_compat> building '/nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv'
cuda12.8-cuda_compat> structuredAttrs is enabled
cuda12.8-cuda_compat> source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
cuda12.8-cuda_compat> buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
cuda12.8-cuda_compat> buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
cuda12.8-cuda_compat> buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
cuda12.8-cuda_compat> buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
cuda12.8-cuda_compat> buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
cuda12.8-cuda_compat> buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
cuda12.8-cuda_compat> buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
cuda12.8-cuda_compat> Sourcing auto-add-driver-runpath-hook
cuda12.8-cuda_compat> Using autoAddDriverRunpath
cuda12.8-cuda_compat> Sourcing fix-elf-files.sh
cuda12.8-cuda_compat> Sourcing mark-for-cudatoolkit-root-hook
cuda12.8-cuda_compat> Running phase: unpackPhase
cuda12.8-cuda_compat> variable $src or $srcs should point to the source
error: builder for '/nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1;
       last 15 log lines:
       > structuredAttrs is enabled
       > source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
       > buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
       > buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
       > buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
       > buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
       > buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
       > buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
       > buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
       > Sourcing auto-add-driver-runpath-hook
       > Using autoAddDriverRunpath
       > Sourcing fix-elf-files.sh
       > Sourcing mark-for-cudatoolkit-root-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run 'nix log /nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv'.
error: 1 dependencies of derivation '/nix/store/v1r1bbx2dycs61hb4wmwkmvg2ih20my3-auto-add-cuda-compat-runpath-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/10zb7dcqnwkla30za5qk1mbghaslg84l-cuda12.8-cuda_cuxxfilt-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ly77jw3cr8h3q49bnnbrsxsbjwvgkk3n-cuda12.8-cuda_cccl-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h7bznjqq87pn0nc9nawwz2zb73di1bak-cuda12.8-cuda_cuobjdump-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q8xx5a1rpklzrq9m2rhm1qqfkan6a6kk-cuda12.8-cuda_nvprune-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y8rd9n90p6r4vwdihcd9jav3v3cykdsr-cuda12.8-cuda_nvdisasm-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3m4cdrma4h6vnnnijwkxr83v8dp31pdb-cuda12.8-cuda_gdb-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1x4xg5bwxi62rgasppgz2r6c4l79vqxc-cuda12.8-cuda_nvcc-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krf4wdxqw9hhil8n99y6hc73zmzdaq3a-cuda12.8-cuda_nvml_dev-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mg4dgjf1r5hhph555svndd1hylw0ghj4-cuda12.8-cuda_profiler_api-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zzd2pal0z18slh1lb9ydrjam08yz9pn2-cuda12.8-cuda_sanitizer_api-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mx5b5413v7d0ik4w33abpgrzcfbgdik4-cuda12.8-cuda_nvtx-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3fn34ncgzd2l4fwfgk26qplr59mmgsiw-cuda12.8-cuda_nvrtc-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/skdlglfli6as8f0whsqlhmkhvwzq8svh-cuda12.8-libcurand-10.3.9.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ix9mp861snix58ji6n59n87bf02i8zli-cuda12.8-libcublas-12.8.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mkrsm1ss1frxa20x82msdi4cbz9n53z8-cuda12.8-cuda_cupti-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5khnncr4275k0dyly0jg31sxz2m8ygxk-cuda12.8-libnvjitlink-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xsmw5wjm5daabsjr6y55v2xbaxipp86z-cuda12.8-libnpp-12.3.3.100.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qpih0n6f9hj3h7w1995ai3sirnfljxn-cuda12.8-libcufile-1.13.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/82dqbnbb2a8b1ib85m69jgp2abkifgy4-cuda12.8-libcufft-11.3.3.83.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v26b8lybyxzyd3fjfm2hcvanxkmclvyg-cuda_path.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/44cbrj5824a2q3gi30w4iyqhg95g7yxc-0004-nvidia-allow-static-ptxas-path.patch.drv' failed to build
error: 2 dependencies of derivation '/nix/store/78p4bbnl6bsi59qspm73v5w9vmaxsr9m-cuda12.8-libcusparse_lt-0.8.1.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ihsaq4zg2qbym7anjvhy56h9ik69n6yz-cuda12.8-cudnn-9.13.0.50.drv' failed to build
error: 2 dependencies of derivation '/nix/store/d5nvbm0q8p020mbg56ak8dab8qc8ap3a-cuda12.8-libcusparse-12.5.8.93.drv' failed to build
error: 4 dependencies of derivation '/nix/store/8icf33v53k54m3pj3sb7ab4l4yzfnrfr-cuda12.8-cuda_cudart-12.8.90.drv' failed to build
error: 4 dependencies of derivation '/nix/store/nlgrc6rqb0wnm97zg8dbxspnvkv36dfg-cuda12.8-libcusolver-11.7.3.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2s6kq31fzlpli5gsv011vw2pzld0isv9-0002-nvidia-driver-short-circuit-before-ldconfig.patch.drv' failed to build
error: 3 dependencies of derivation '/nix/store/dwm45vd22s6qnvp1gr668hbkzjd31sca-cuda12.8-nccl-2.28.7-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cy0qd52hfdpxm4ganxmvklslkb1gzgyz-0003-nvidia-cudart-a-systempath.patch.drv' failed to build
error: 2 dependencies of derivation '/nix/store/fcc18dwa7j7i6h85k2phga5hd0556jk6-hwloc-2.12.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/sz5q5az7pcgmhbmln0kpg51lwwbk43k9-python3.13-numba-0.62.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/jwv5nqfxr0v3dkwj97djv9308i92gyib-magma-2.9.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/8s6zp845b8blm34m40df95avrn3i2abb-cuda12.8-cudnn-frontend-1.9.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/vavklyh9vdcvp77yaqi0dsjwabc4fmrd-opencv-4.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n387cvxflxx1ldnxzykdqh90cbq73sdh-onetbb-2022.2.0.drv' failed to build
error: 8 dependencies of derivation '/nix/store/dprdldxxnzyh1mbm40ss0wrs29sknqxg-python3.13-triton-3.4.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/xxj52barx31pghmgs1n5xhhzpr53l3hz-frei0r-plugins-2.4.0.drv' failed to build
error: 10 dependencies of derivation '/nix/store/b9wkm34bjg8kk0fmzgsnddvvhwg0mbww-onnxruntime-1.22.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8lhx1q4c7aziwfamg97dc2y2i4l20kf8-appimage-run-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pxz723n5swdh0awhyyq5025jspwz3f48-libblake3-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phlccih7qiig8mhdg9q3f4ki6gqdh31n-ffmpeg-full-7.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mna8pyzpnaarjzkh0537yym943mb1a6v-firefox-unwrapped-144.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x0yzmjmha5mw8y070d6jzv9ksx1ymsxr-thunderbird-unwrapped-144.0.1.drv' failed to build
error: 7 dependencies of derivation '/nix/store/35piwil3p2as26rgj1a9c9nr7n3m2bbc-python3.13-onnxruntime-1.22.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sicbyn5j1m0cqfvgw1wq39n43miymmpl-appimage-run-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w088r1spcwpvkx3bvrg7d39lq024i5mq-nix-util-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0f6a4hikaspi8da5fgjjzp246spjlyb2-nix-2.28.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hv7d3spc9hwxaslwmvxi9xmbhdhc1qwz-ffmpeg-full-7.1.1-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5iw4rk71pygvpp4m165d5300krrmzb4c-firefox-144.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hjnxyafwlbvjkl737bpa5pb9flq7xrpd-thunderbird-144.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n71r6gnn6rqr3r6ig5syhj69dh3m1b8l-python3.13-pysilero-vad-2.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hcv4r6iy27pfwb4knhva0jsycirwqpvr-appimage-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7vl2k5s0v22wv4j01p8765nnzhbqji7b-nix-store-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/if1wwwwijf12lr2qjl9widpz3ghcd2yv-nix-util-c-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x4368y8is7dwn2gydiy8ysxip9al491g-nix-du-1.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5l7iz05kkgwdknfqqas3lkiqv3rpp7s3-firefox-144.0.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8gfrk58acdn30sw1i2jkgmv4czirf1nn-mozilla-native-messaging-hosts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8bch4xz8bzpv92fh6lfdigx8sa9y6jnf-search.json.mozlz4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l581nqvr6ffkrwbwzc13a1yskdkcqasr-firejail-wrapped-binaries.drv' failed to build
error: 19 dependencies of derivation '/nix/store/6cnf90i584y855yys13bn9dcg4a5gblm-python3.13-torch-2.9.0.drv' failed to build
error: 20 dependencies of derivation '/nix/store/ywzl58mj629d955bbbms644mnb4sih4w-cuda-merged-12.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4pk35vhykkrp25ghazxl0d1hn5nrlkzb-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q256n1n122gavan2x8wfzc6xqa3c5f02-X-Restart-Triggers-systemd-binfmt.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k3i1abf9w6v6hmi94nq36xy6mhy3kjxf-nix-fetchers-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gxmchv0sjb973l2zi326qbldilikzk5w-nix-perl-2.31.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/psv6g70qvs69ny05vh66nfimhhx1ynir-nix-util-test-support-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cz7mp466z289crh85fcfq4vwk022pwhp-nix-du-1.2.3-fish-completions.drv' failed to build
error: 2 dependencies of derivation '/nix/store/bwqpj7n62sdy9ryx8qm6j50hdfiyx4kj-nix-store-c-2.31.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/sw8xhasygj7v4fvbhx0hxgyh81dqywvg-python3.13-torchvision-0.24.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xrk2m3kdv8w9w94z4iqvx3pqagb8z6g3-python3.13-torchmetrics-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/62i2c0q9bkw6cr7707bcs9m3rvpb6935-python3.13-iopath-0.1.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jpaf5k8ii0v2pawa4f3a3b2mr407959v-nvtop-3.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v6vlg6c16g3hadnlvyhwr232r4l9cbrj-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yki5z0zgqzgklzv8d7ypc700dggjzy2y-unit-systemd-binfmt.service.drv' failed to build
error: 3 dependencies of derivation '/nix/store/zbr1xqr1rrvyfcvk6chdqqc9xjnqhni9-nix-expr-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/vrqnx42ibvp29702gqxzk4d32v3ns46l-nix-util-tests-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/wgsdc8in9y8hzy8xydlb9ddymjx8yvip-nix-store-test-support-2.31.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/drarh72ksk5vdpgnsz0sax6gh3bz64c8-python3.13-tensorboardx-2.6.2.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/v0p48r4bhkf7j90q5r0k55mppc8asqg1-python3.13-pytorch-lightning-2.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/21bqvjbapsjrpikn1ljnabkx82rd3qhm-python3.13-fvcore-0.1.5.post20221221.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x0q1zn2969ic51axqql02l1xvhfza5d5-X-Restart-Triggers-systemd-tmpfiles-resetup.drv' failed to build
error: 2 dependencies of derivation '/nix/store/kixqx1x1zjnbasjrlzrv7va7j6jsnax2-nix-expr-c-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/zxk4pzj61247s6dsksam9jcbnpml37gc-nix-main-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/zviqmpkdfbyfjwkjphsrvyms83n66sz0-nix-flake-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lhw31awkk2ajiy37gsf6cqy3hpm1pjsm-nix-util-tests-run.drv' failed to build
error: 3 dependencies of derivation '/nix/store/pi0bsvrh0yf74ra3mn77jfj1x8y690xw-nix-store-tests-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/0k9cyckr4vql88la95d9whjg9y4ydhhv-python3.13-lightning-2.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jlhszx77gry4zxha94q5ignpchkygjp5-unit-systemd-tmpfiles-resetup.service.drv' failed to build
error: 4 dependencies of derivation '/nix/store/5l5pfq5c5j657y5dpsvqyrirp4d3vhsh-nix-fetchers-c-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/si0zyxiiisr20582fcxhrz3kfy9fa3ln-nix-util-test-support-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/2i7cn5c5dbhb1xizyhgbhwsi97aba5dx-nix-main-c-2.31.2.drv' failed to build
error: 6 dependencies of derivation '/nix/store/v35h6hvahqmch84z523alhmdmvwd7zkm-nix-cmd-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4g1bm8cayb9r8fc48h9whchbvlbf87wk-nix-store-tests-run.drv' failed to build
error: 4 dependencies of derivation '/nix/store/6nxh8aj35x55n5ifqqzvlhi4pcmk07ih-nix-flake-c-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/dsjpjlvxxjnj2ha1kiiqlslrv2a36l29-nix-fetchers-tests-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/7rvhvhyxd5q6i97gr2azn7a6j50cwwd2-nix-expr-tests-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/spshslz36pvwiz63jib02rd6ms4yd8p6-nix-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/x5jfb44jla86j8w5ir6x136bgba77c0q-nix-flake-tests-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jwjd3r0a3hx6xh7mm37qy4bmpd1w9n0q-nix-fetchers-tests-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5vlx73mxfl26r64ksxizq458yvq0m1fd-nix-expr-tests-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5knsvi5k0y8mwzq2v8g8h6rzfw7sxx8p-nix-manual-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/q0wx93hmwx9wl6fk719b8zwrcmizalmq-nix-functional-tests-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3x7390xwynjbaghsfyw8cxf60iyhya5p-nix-flake-tests-run.drv' failed to build
error: 22 dependencies of derivation '/nix/store/rj0sn4mn7149h4xj0rlh5500zp0vnqwa-nix-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/82ds390ph18znkz4ljdymmwy9xw82pma-nix-index-0.1.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mkfw5y0rz9cikas9nyhc7dxa9cmf1p03-nixos-option.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bm457b10dx9c0p7avziyca2n8sbym5p3-lazy-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y5sgbyds6lq0435b3b01gkjas30xvwf4-nixos-rebuild.drv' failed to build
error: 1 dependencies of derivation '/nix/store/11j46vvjqskrnd51zqxpz33566lbpjnj-nil-2025-06-13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gqgjwp4mkhhzvgd3km6h2qdai7jk7akb-comma-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hzy1vayr89apq01gmy5lfyy1wgk7xf9i-prologue.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xa0gk8cz693am505bz2nwr3sdh1q56mb-etc-bashrc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yrfqgpv253xhiify94x7vzz8y4xd2zar-etc-zshrc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/p5zgc1ah4lbg78yhhg6220db2xgbdzgi-comma-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1wk2qfn912r40a6sw4pggq4xvfla9sin-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rnkp3jiln2bwn65cbmpv9kbkil29ixpf-sudoers-in.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8baplycwqncmgfcshzqivqsqw18g4flp-nvf-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i27yh7024dql80b9i4am2h553pq35dnn-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pv815z3fhh1ly1lvd8jlqhzjjsm7wy3v-comma-with-db-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vjaj2cgw1yhklcj2i9jbiiyynpbhcmhv-nix-direnv-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4bwl1dgbf5d9vqd0ra4s5xb0c4n09m1s-nixos-configuration-reference-manpage.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vb0g8islk8rsy5gxiflphhkakh2flnv9-sudoers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/20c41rhbghfvdrc3akyiwbcflklcvd3d-nvf-print-config-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m3b7r9agp0fpd30s8arckcjf3yrh0vam-nvf-print-config.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b3a6abljhna1vgg4v9fxp6cq88dr2l8h-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cgicjp80qs6vd8ff8xmsxxs1sgb77da4-comma-with-db-2.3.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zbz6fbvsrcd50sxrambp6c93bsvb2xg1-mnw-configDir.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i7hgil6rl92407ybbbcx50k4ccrxcham-mnw-0.11.4.drv' failed to build
error: 3 dependencies of derivation '/nix/store/vzg48y4kq4hdmf6239irh9za6jr6vzdw-nvf-with-helpers.drv' failed to build
error: 8 dependencies of derivation '/nix/store/fagcxrk92k2zq1spl2jm24hrkll4lr4z-system-path.drv' failed to build
error: 8 dependencies of derivation '/nix/store/lv9mci4dqpkwlwv2j651sy1jr0w88i42-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kbvv11yjqm7v6xwdh35p2csk1znqvvak-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h7x1k3klsswln5gn370iyi8nswfd7a9v-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z6gpg99sm91jlfzfy5if1yjh6b2khj60-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8wnhh9ssdl256mw0p6vc6fmv9mgja5rj-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h6q5b7774yvi26lhi91vyyx52k6wlnyl-X-Restart-Triggers-dbus-broker.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gp1811ab100as6pfh8rmm7hf1j5z1zqa-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9aznqmsnmy6nbbk5p6qcfg05fxivriya-etc-man_db.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/85w4mna5d1z6vfnaynhpr7xifnb4dcxa-unit-dbus-broker.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygfc35ypq5gyjczz6fmy0rlgsvrmdklp-unit-dbus-broker.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g4m4xifjrzi08pnky1pgry6zdy0486xx-user-units.drv' failed to build
error: 6 dependencies of derivation '/nix/store/vvvizjvfizvz1wxgg6phqpsq7dhi7548-opencv-4.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/igqrmdjalyg458k0gispxdris3m1fdf7-python3.13-pillow-heif-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0dly3ahbrqs3x5yn9mnnnw32n93jv7ci-python3.13-imageio-2.37.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0nsvgpcblqm1lgxzh41l3nyqc1f3j80g-python3.13-scikit-image-0.25.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5a1gh6g6ywmg81shkrl2np8jq4n46vbf-python3.13-plotly-6.3.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/hdggkq8q5bcscay6wv75hp89affwgbmc-python3.13-optuna-4.5.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mqx7x1way1jic9w13lswp5zi6xmirjmy-python3.13-resampy-0.4.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vsmdqvcdr1lwn4i08rxggfmf676qfyhm-python3.13-librosa-0.11.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/ar86gd5a8pvwm6a4a2ynphv56c4c9p12-piper-tts-1.3.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qlizmrk3r5332a5sjv21lc31ws6irznr-calibre-8.13.0.drv' failed to build
error: 5 dependencies of derivation '/nix/store/kc7shr71gw4ijlb52rvcc18r8p644rlg-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vp41kyax9daa6j124qhp25iy7bhh4izr-calibre-8.13.0-fish-completions.drv' failed to build
error: 5 dependencies of derivation '/nix/store/qglyfc12rgk0bsdicyqbf2k9d6j0zjaw-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3lya8yhcilrzrz0ybf0fc69iij5gd9mk-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/38lvdzxsz1mvq8pzj7zryrdk2ix00cad-hm_fontconfigconf.d10hmfonts.conf.drv' failed to build
error: 5 dependencies of derivation '/nix/store/kpvkm6n485m1ygfll0w5k2d8ss2frzkw-veilfear-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0lv1ms6fjw1bzskg1l4pq8zc620208f-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f5qfxk158qjl4dp4hbm6jj5lqd468kyx-hm_.manpath.drv' failed to build
error: 6 dependencies of derivation '/nix/store/xsgx15cali2wia7dg27jlyqqk8n794cn-home-manager-files.drv' failed to build
error: 7 dependencies of derivation '/nix/store/rv8jafkd37sdp6gfdchqr3prphw0hqpz-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iv62vgywbhi28bcvvkk53h5234p01hy1-unit-home-manager-veilfear.service.drv' failed to build
error: 6 dependencies of derivation '/nix/store/9r2ahfwrj9id6ddhmhj97cbasnq25idx-system-units.drv' failed to build
error: 10 dependencies of derivation '/nix/store/cs2jhvn8hmcmba2vw13szl8d6zqrzcmj-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ffi2464v0s07zr1yim94aqxrgjgmvs2h-nixos-system-Nix-graphical-workstation-25.11.20251105.dirty.drv' failed to build
┏━ 1 Errors: 
┃ error: builder for '/nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1;
┃        last 15 log lines:
┃        > structuredAttrs is enabled
┃        > source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
┃        > buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
┃        > buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
┃        > buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
┃        > buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
┃        > buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
┃        > buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
┃        > buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
┃        > Sourcing auto-add-driver-runpath-hook
┃        > Using autoAddDriverRunpath
┃        > Sourcing fix-elf-files.sh
┃        > Sourcing mark-for-cudatoolkit-root-hook
┃        > Running phase: unpackPhase
┃        > variable $src or $srcs should point to the source
┃        For full logs, run 'nix log /nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv'.
┣━ Dependency Graph:
┃                   ┌─ ⏸ cuda12.8-cudnn-frontend-1.9.0 waiting for 1 ⚠
┃                   │  ┌─ ⏸ cuda12.8-cuda_cccl-12.8.90 waiting for 1 ⚠
┃                   ├─ ⏸ cuda12.8-cuda_cudart-12.8.90
┃                   ├─ ⏸ cuda12.8-libcufft-11.3.3.83 waiting for 1 ⚠
┃                   │     ┌─ ⚠ cuda12.8-cuda_compat-12.8.39468522 failed with exit code 1 after ⏱ 0s in unpackPhase
┃                   │  ┌─ ⏸ auto-add-cuda-compat-runpath-hook
┃                   ├─ ⏸ cuda12.8-cuda_nvcc-12.8.93
┃                ┌─ ⏸ onnxruntime-1.22.2
┃             ┌─ ⏸ firefox-unwrapped-144.0.2
┃          ┌─ ⏸ firefox-144.0.2
┃       ┌─ ⏸ home-manager-path
┃    ┌─ ⏸ user-environment
┃ ┌─ ⏸ etc
┃ ⏸ nixos-system-Nix-graphical-workstation-25.11.20251105.dirty
┣━━━ Builds           
┗━ ∑ ⏵ 0 │ ✔ 0 │ ⏸ 166 │ ⚠ Exited after 1 build failures at 14:28:51 after 3s
Error: 
   0: Failed to build configuration
   1: Command exited with status Exited(1)

Location:
   src/commands.rs:693
```
### Additional context

`nix derivation show --recursive "$DRV_PATH" | rg --context 3 'cuda_compat' | wl-copy`

Details
```shell
    },
    "system": "x86_64-linux"
  },
  "/nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv": {
    "args": [
      "-e",
      "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh",
--
    ],
    "builder": "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash",
    "env": {
      "__json": "{\"allowFHSReferences\":false,\"appendRunpaths\":[\"$ORIGIN\"],\"autoPatchelfIgnoreMissingDeps\":[\"libnvdla_runtime.so\",\"libnvrm_g [... omitted end of long line]
      "out": "/nix/store/v10kzg12487qpll84irwxz4xh9rzfpva-cuda12.8-cuda_compat-12.8.39468522"
    },
    "inputDrvs": {
      "/nix/store/6kln5jc2vrflzhqjik73bq8d1bi351hj-bash-5.3p3.drv": {
--
      "/nix/store/rd3j6arqyx228zk1ds4gn5c48q1g536h-buildRedistHook.bash",
      "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"
    ],
    "name": "cuda12.8-cuda_compat-12.8.39468522",
    "outputs": {
      "out": {
        "path": "/nix/store/v10kzg12487qpll84irwxz4xh9rzfpva-cuda12.8-cuda_compat-12.8.39468522"
      }
    },
    "system": "x86_64-linux"
--
    ],
    "builder": "/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash",
    "env": {
      "__json": "{\"allowFHSReferences\":false,\"appendRunpaths\":[\"$ORIGIN\"],\"buildInputs\":[\"/nix/store/z7a34j3xnp66rpddayyxrxwsahxccbip-gcc-14. [... omitted end of long line]
      "out": "/nix/store/3kipghm6xnk7pf6qrq9dz9x1wbbd54wp-cuda12.8-cuda_cudart-12.8.90"
    },
    "inputDrvs": {
      "/nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
--
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "libcudaPath": "/nix/store/v10kzg12487qpll84irwxz4xh9rzfpva-cuda12.8-cuda_compat-12.8.39468522/compat",
      "mesonFlags": "",
      "name": "auto-add-cuda-compat-runpath-hook",
      "nativeBuildInputs": "",
--
      "system": "x86_64-linux"
    },
    "inputDrvs": {
      "/nix/store/1b19vf2y01bf3c2mxvl24gx8x39wi8z3-cuda12.8-cuda_compat-12.8.39468522.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-Veil, NixOS, 25.11 (Xantusia), 25.11.20251026.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sja6jggc51h6cgq6iqffrjykh2lx6hw1-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8svi2vwigysdq4mm5wmv95xvljyp0kpg-source`

### Notify maintainers

---
@ConnorBaker
@GaetanLepage
@SomeoneSerge
@samuela
@prusnak

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458799
