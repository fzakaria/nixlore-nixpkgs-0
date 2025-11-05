From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Wed, 05 Nov 2025 16:34:47 +0000
Message-ID: <458799.c3492217405@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3492217405
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```shell
error: 1 dependencies of derivation '/nix/store/a6klwbzwwxa1g8nrx7ppxwlavz985fwr-unit-home-manager-veilfear.service.drv' failed to build
error: 6 dependencies of derivation '/nix/store/5j3wb23y7nx688qd4vi2qcwns1m3aad8-system-units.drv' failed to build
error: 10 dependencies of derivation '/nix/store/lcrr1ddn60dniya9y12ix2qpwka8frap-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vgc346s67fjchbpjhj8djwan32vgcmw9-nixos-system-Nix-graphical-workstation-25.11.20251105.dirty.drv' failed to build
```
2. ` DRV_PATH="/nix/store/vgc346s67fjchbpjhj8djwan32vgcmw9-nixos-system-Nix-graphical-workstation-25.11.20251105.dirty.drv^*" `

3. `CUDA_PATH="/nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv"`
4. `nix why-depends "$DRV_PATH" "$CUDA_PATH" --impure`
Details
```shell
nix why-depends "$DRV_PATH" "$CUDA_PATH" --impure
error: builder for '/nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1;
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
       For full logs, run 'nix log /nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv'.
error: 1 dependencies of derivation '/nix/store/ch0iixvhmwcnjfn4x30x2z086dx809vk-auto-add-cuda-compat-runpath-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nhrxwqgn5mvl9lhp15byg49r5p2d7fab-cuda12.8-cuda_sanitizer_api-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/csrxfcvm6k1lbiar4j4vyxhlj2dgk2q9-cuda12.8-cuda_gdb-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nxmcfh2dcnfjvwbfhdck85wgdi5zqk1z-cuda12.8-cuda_nvdisasm-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pff1wbvanjw73pb26ci9lw5rzzg7zcm4-cuda12.8-cuda_profiler_api-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vrh1naccl3kc07flbzzgndvrhw6kbhh2-cuda12.8-cuda_cccl-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s46kmb0s83zr5laxy9pbsda6jh3r573j-cuda12.8-cuda_nvprune-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vvmqk53m36qn22ndylbf3x6896ygr84b-cuda12.8-cuda_cuobjdump-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/laxyza8dc3imfzhi07mw758y0k9hwr1q-cuda12.8-cuda_nvcc-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1w28gfmgnrxj3hkzasfnrnlka7l1c3si-cuda12.8-libnpp-12.3.3.100.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dyv23cl6zlrd0wqgaw1vapjx69y53i54-cuda12.8-cuda_nvml_dev-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/50vqgxd51md8gj026gb04v1g9k0gs4gy-cuda12.8-libcufft-11.3.3.83.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x7mpyyw0zwakkqhymi52yn80dfp9mgw2-cuda12.8-cuda_cuxxfilt-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/plfxzijri3hdaw0cs40v84dxq24vm2nn-cuda12.8-cuda_nvtx-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/djv066npw6vczrydjvclda0k7qarsmsc-cuda12.8-cuda_nvrtc-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/19ixkfwvs9wcgpsmq6vnzw654sslnrh3-cuda12.8-cuda_cupti-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ggczamf7m0bgrff0a2wc5j1v6f5qyawx-cuda12.8-libcurand-10.3.9.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fda1r13yvgnfcsgpzhigwxd883m6znxp-cuda12.8-libcublas-12.8.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xr8a8wp9bnjf1402v6h29qxnv51bsjxd-cuda12.8-libnvjitlink-12.8.93.drv' failed to build
error: 3 dependencies of derivation '/nix/store/d6dm4jb42wanjkw0k2gblafp40w0nc46-cuda12.8-cuda_cudart-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rajfnkni6a78g7cxwpfqwsgqbj0pbpza-cuda_path.patch.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ff4mdg3nrrw71b4djazh1w8ynk5ma44h-cuda12.8-cudnn-9.13.0.50.drv' failed to build
error: 2 dependencies of derivation '/nix/store/qyi8jrxrk2y4s9zcy9ihx0na28qmlxjz-cuda12.8-libcusparse-12.5.8.93.drv' failed to build
error: 2 dependencies of derivation '/nix/store/gjr31ml7vddq8lgrwc747g66mgfh1cl5-hwloc-2.12.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/2lrjfq0sdy1g19pf2r0js1y84l88501a-cuda12.8-nccl-2.28.7-1.drv' failed to build
error: 4 dependencies of derivation '/nix/store/6zm7p502mv53gkai4s3shyr4dmvzqg32-cuda12.8-libcusolver-11.7.3.90.drv' failed to build
error: 3 dependencies of derivation '/nix/store/a5r7nc2v2nwgxr1wyzqrhx5rwqlffz7x-python3.13-numba-0.62.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/p1ccj0mjvali0wnbz28sy8rj9w5j3dm0-cuda12.8-cudnn-frontend-1.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5h3j7b5yvwb3n7zj1n9w90ldlb0fy5ap-onetbb-2022.2.0.drv' failed to build
error: 10 dependencies of derivation '/nix/store/0rvq3ci0ssyrdlaip4q3fkvfgppzxvyq-onnxruntime-1.22.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8wnpvz9s9i223ijd7rv9dqffdqw3bglk-appimage-run-fhsenv-rootfs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fynad2iwb659zx40ffr7mimixrwkny21-libblake3-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bsdyqc814vsmyvf2pm0q9llvzmi3z9s0-thunderbird-unwrapped-144.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3az7dbbip01ij1xswgq1dqbaavg7zhkp-firefox-unwrapped-144.0.2.drv' failed to build
error: 7 dependencies of derivation '/nix/store/yj9mbddc03604d59x7gaifwjqgqa4kza-python3.13-onnxruntime-1.22.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/swafk0wqm3p25dnxhkfvdvldlalmz4l9-appimage-run-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pql7jfny9f3w9gmhmzj7k3g9vw4pdw8z-nix-util-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a0rv1immig5h9w2px10dq8in4anjn57i-nix-2.28.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qbxw68pzsp43inmy6h802s6fwbfimq6k-thunderbird-144.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/szdq3fmai52ygh1kw1a2y65g6glj93c3-firefox-144.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r351vsybi1rpbkxc7z3l6ld9lhgmsvwc-python3.13-pysilero-vad-2.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jkjg2x3d4ykl55kr4l315lkxl2af3agq-appimage-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6pgbnyv9bvnmkzhk63zknbm9jjli6x0h-nix-util-c-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7779fhx76252dwpd88ysbscah09xr3xs-nix-store-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jdb66777ix503zvrc59qv4wsypac6cfi-nix-du-1.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lzjcb022259axnh6q24f8rpyzbv0sawa-firejail-wrapped-binaries.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jvpacz7s5wj7ady513gk34x4c37s86z2-firefox-144.0.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l1cnj5v8cb6mhhpv4gxaa1lpz34wzd6p-mozilla-native-messaging-hosts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2b1r9ih3s5p8m8c2mly49bf7ck9283ml-search.json.mozlz4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i29rdama37ap4z06j3yzbf62bizza9sh-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j9k4pr7v0slnl07f03fcrj9s08mi90lw-X-Restart-Triggers-systemd-binfmt.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pmbkw6w3vi1f7jppl9z7libp478syvas-nix-util-test-support-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/byk5fxbsk5wbg10w9jhk1wfbsclwlnd1-nix-perl-2.31.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6zk3r26d2yamqi7j74wpad7rwqhmm9r4-nix-fetchers-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yzlbb8vwlnsrf63flc6m97gn4p914cdl-nix-du-1.2.3-fish-completions.drv' failed to build
error: 20 dependencies of derivation '/nix/store/nv3vyllw1r739y36x6iyixkym1m2x1wb-cuda-merged-12.8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/cf675hdb7wm6jshsq17p76lyv1h2lybk-nix-store-c-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r54xnijrr968wr45q2gynjvc5wxy6vjc-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ym61vcs5jg1nvivih91cl9lbairm2w5n-unit-systemd-binfmt.service.drv' failed to build
error: 3 dependencies of derivation '/nix/store/rj9f12c20m5nkmil6y5brfg1cg1ld3fq-nix-util-tests-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/k07gb38ik8y9aw7llln3xa1c0aksvj2d-nix-expr-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mhnc09jll0jymmafkm5iz2hfsw6prpxc-nvtop-3.2.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/g56g2k9fvx19r6446x3qnvki0w6vdsfs-nix-store-test-support-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6rh1wc64xv7fbh9nirmmx4w41qih2cxh-X-Restart-Triggers-systemd-tmpfiles-resetup.drv' failed to build
error: 1 dependencies of derivation '/nix/store/17ahb801iifvz326bm2kny6d02vfafzr-nix-util-tests-run.drv' failed to build
error: 2 dependencies of derivation '/nix/store/p1ll6ikzrvzrxdvssfpf9k1nphl5faj7-nix-expr-c-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/74zxlv472hzli06zfp63fdabw15j5prq-nix-main-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/gqphpr8f4dc4yx3wnrdf37jl3pnjpsc0-nix-flake-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/iz84wzxxhf0sliqfp1337clf4afyh9sx-nix-store-tests-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8jc42gv830s07ax0cvkwvqli2z4lvgm5-unit-systemd-tmpfiles-resetup.service.drv' failed to build
error: 4 dependencies of derivation '/nix/store/17s048vylfw40z21ris9sr7sypr4x1kq-nix-fetchers-c-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/sfd5iqabi0pwg11maa8s2mrrr01qszww-nix-util-test-support-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/4vdvxfg0rmykzi2bxc3x3kdx1cpq5yqx-nix-main-c-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b8pc4l9pr2ci1m8rjwv38nr8llw8v8ca-nix-store-tests-run.drv' failed to build
error: 6 dependencies of derivation '/nix/store/yqxg8jqy1vrdqs2sanxvj6fq0w0piqpk-nix-cmd-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/2qvpgsgfcbc2rjfcq5rck19bc7kgz69d-nix-fetchers-tests-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/q0ppvh3mq89zs27c6d3abhjzam9n4hnj-nix-flake-c-2.31.2.drv' failed to build
error: 3 dependencies of derivation '/nix/store/f6yk1n112mdcgc7pb488i2wz61zmllw5-nix-expr-tests-2.31.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/gcvfxy4hg5m3n7zgcxxi2gwjdmgjhh96-nix-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k1g35gvy3v7mjz6q7g1szq55yzzh0czc-nix-fetchers-tests-run.drv' failed to build
error: 3 dependencies of derivation '/nix/store/2ls74z0rkb53a3nfxkh2naq7payqrmsy-nix-flake-tests-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n6prw9kjhcik8czcgadhspfv2bl12xv8-nix-expr-tests-run.drv' failed to build
error: 3 dependencies of derivation '/nix/store/02w96srqp1k7hzd4qq4jb5nvsl2zyf7c-nix-functional-tests-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ih70wlrbvaaadyad17i4wjm16bmgikqm-nix-manual-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b06ghnb420mzbwvpv0pll4l3b5p38j5k-nix-flake-tests-run.drv' failed to build
error: 22 dependencies of derivation '/nix/store/q0952pv2lznsdrv3pjrzqqqf06yihi67-nix-2.31.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rxxs4nv4iaa8q3r872k6msakv9pqbbgw-nixos-option.drv' failed to build
error: 1 dependencies of derivation '/nix/store/956j745m90qpncmv055pddzqph2y2539-nix-index-0.1.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ab7324j7hfzhcycqi7xl7s0fv3siajr7-lazy-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bzm1inwzndylj6vnrx7q8dw5n2dfnm79-nixos-rebuild.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rca33r69fmna2sljhww5h9nvm4lvmgr3-comma-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l43dzlhw5f1rzicm74lwq0n938s119j6-nil-2025-06-13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8c4a9g3i3vman1m6yxa8c6hcs24k8dr2-prologue.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yzj2fj3gssv9qabnybak3wq01xz1b4ax-etc-bashrc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/icr9rvv6q72k4n50f9z7p69xj1nxfzxx-comma-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/minrmc3aaxkd3n6iafgwizn1v2s1pm9x-etc-zshrc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lrgbsl46jwfh2503zhhlkzpx6hbkp6li-options.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7nifw5p1x9bywxggqkabr6p12jcgzy14-sudoers-in.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cv54mq5aq01na5m0xk49vm88djy18d17-comma-with-db-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8dfpb7z0p6d7pk9h4gqfc8hx2nriwbip-nvf-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pm23qxxn3l9cjxr73f1wa77gr89sljvm-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8p3dxc3iickgd2yg9iada79kmb3qfm53-nix-direnv-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cljwfi2bj3bkgknclks81m69fi4nzcl9-nixos-configuration-reference-manpage.drv' failed to build
error: 1 dependencies of derivation '/nix/store/10np6fl1lkv9mrz59hnx849r4h030v7a-sudoers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lx0a7irjqi2lrv2mggg8ixrgk5zlmlzn-comma-with-db-2.3.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4x4yczlfv45vlnq7x1fa7bqcw56w2pjh-nvf-print-config.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nk816qsm3zqb2nmikz3rwbca6ncawjj9-nvf-print-config-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s88f0n4rp9d63n1hxbbdkmzymi8khfls-init.lua.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v63j5wg9hgmz1cipz765akaqhgcqsdhy-mnw-configDir.drv' failed to build
error: 1 dependencies of derivation '/nix/store/al803kk2dxn789wzycmwzdj83vcgqc2m-mnw-0.11.4.drv' failed to build
error: 3 dependencies of derivation '/nix/store/p33cx92l4dmdqrrbg48h5ka770cv7riw-nvf-with-helpers.drv' failed to build
error: 8 dependencies of derivation '/nix/store/179l2v1x8wi04qggj4j30j2ssyhw6ma8-system-path.drv' failed to build
error: 8 dependencies of derivation '/nix/store/d4ijrnsgs5mygba7fzsy013icdixf84q-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zaf2l4axa1zz4py36cp4s0c862k7yv7i-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fzgabw1xh7vd21fjr10aa0fsrh80z98n-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nxazhmf2392jygjg36chffm5p5jhavwi-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5bcvfksswv4f78zs8arc0f618g2m30qs-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pzfvrfydchxaj28rlmqn4gndycayr7gq-X-Restart-Triggers-dbus-broker.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gb4pirqlspvz9qg4q5pgvh5y6infwhy9-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ip1vsyp8yvy1d3virj041ripr23igqa-etc-man_db.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p59vra9a4gqhfdwxj71qg2v9n0mpmzf6-unit-dbus-broker.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4v0x7l4a2b257r3qpfxaz9jy52l2vpr9-unit-dbus-broker.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/svniapzawklraw3ajsbz4an6drf45ans-user-units.drv' failed to build
error: 6 dependencies of derivation '/nix/store/6x5a8ywfhqvhnplgyd9pcyis3622gfaz-opencv-4.12.0.drv' failed to build
error: 3 dependencies of derivation '/nix/store/mvjbdv7xswxd6ipcx1w8gbfqd4canzjb-frei0r-plugins-2.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l5kv4gxpgibx7vvc0fpdwirj6pkxpqkj-ffmpeg-full-7.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/figx2cyzxznqjv8nny91mk470p6camkr-ffmpeg-full-7.1.1-fish-completions.drv' failed to build
error: 6 dependencies of derivation '/nix/store/6423z7jw85h53lqh5zy007jf402kbrvl-magma-2.9.0.drv' failed to build
error: builder for '/nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1;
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
       For full logs, run 'nix log /nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv'.
error: 1 dependencies of derivation '/nix/store/ch0iixvhmwcnjfn4x30x2z086dx809vk-auto-add-cuda-compat-runpath-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/laxyza8dc3imfzhi07mw758y0k9hwr1q-cuda12.8-cuda_nvcc-12.8.93.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jlm59h80y7mb8z99ikggwqds352pxbp9-cuda12.8-libcufile-1.13.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vrh1naccl3kc07flbzzgndvrhw6kbhh2-cuda12.8-cuda_cccl-12.8.90.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fda1r13yvgnfcsgpzhigwxd883m6znxp-cuda12.8-libcublas-12.8.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fgln84chn9a8rw12s98lbg5wc6k63wq9-0004-nvidia-allow-static-ptxas-path.patch.drv' failed to build
error: 3 dependencies of derivation '/nix/store/d6dm4jb42wanjkw0k2gblafp40w0nc46-cuda12.8-cuda_cudart-12.8.90.drv' failed to build
error: 2 dependencies of derivation '/nix/store/9qs8dqj387wqrbh9slr1lrx2iks9h20g-cuda12.8-libcusparse_lt-0.8.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z3r3bk7mk4v56j9vfamr9pns16cfi1kk-0003-nvidia-cudart-a-systempath.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ka94a4rs9nid1qbd5z64q5pqsvlngkhk-0002-nvidia-driver-short-circuit-before-ldconfig.patch.drv' failed to build
error: 8 dependencies of derivation '/nix/store/mz961i24fcbv7fq15m5wq801djax1qg3-python3.13-triton-3.4.0.drv' failed to build
error: 19 dependencies of derivation '/nix/store/dlyvm91042bj80524f6qjniz86x4al83-python3.13-torch-2.9.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/7v7d6a1h4i27ah8hv0sps1zywa02pjrn-python3.13-torchvision-0.24.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5dh4sll09ac4jzdlzid504pcfvh3a2ls-python3.13-torchmetrics-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9vdvd02aq28v6r7ziwl9p3ppkndnpm9n-python3.13-iopath-0.1.10.drv' failed to build
error: 2 dependencies of derivation '/nix/store/akmf2sqfx90a9ja4gb7zdhl4w14x0m7w-python3.13-tensorboardx-2.6.2.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/pz6wnzpaiidk5nmbksfs5785vf15dzsh-python3.13-pytorch-lightning-2.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sdv6hf2dskhm3n070vax4khp3li1f0v0-python3.13-fvcore-0.1.5.post20221221.drv' failed to build
error: 3 dependencies of derivation '/nix/store/b8vc3gcn2q47rmnqi53dpz6mjjygk24p-python3.13-lightning-2.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1w28gfmgnrxj3hkzasfnrnlka7l1c3si-cuda12.8-libnpp-12.3.3.100.drv' failed to build
error: builder for '/nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv' failed with exit code 1;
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
       For full logs, run 'nix log /nix/store/rzybfrchp622im3gw4vyln8wnzjcy9sa-cuda12.8-cuda_compat-12.8.39468522.drv'.
error: 1 dependencies of derivation '/nix/store/ch0iixvhmwcnjfn4x30x2z086dx809vk-auto-add-cuda-compat-runpath-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/50vqgxd51md8gj026gb04v1g9k0gs4gy-cuda12.8-libcufft-11.3.3.83.drv' failed to build
error: 6 dependencies of derivation '/nix/store/8bg0wdnv3pz8nshdxgm4y7scnqsgj1hb-opencv-4.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8hrxmwnbq0x1pa2kff8g9di1car1nddp-python3.13-pillow-heif-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v3kf3qqhkia0ph2hhjfr4dwwx0d10and-python3.13-imageio-2.37.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m05mz6xalz4awm6qljcycjwbp9pkm39k-python3.13-scikit-image-0.25.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4m6c604v77kyn48l2khj7r5c0q1zbl5b-python3.13-plotly-6.3.1.drv' failed to build
error: 3 dependencies of derivation '/nix/store/sp8zmxfr2l68kjzh8pn52byzmag2c6rx-python3.13-optuna-4.5.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/z64kkkmgk411l87gh1wm2dhpdi8ci4di-python3.13-resampy-0.4.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/d53cp2bcp5dw1x29bjgjsk79cx54ahys-python3.13-librosa-0.11.0.drv' failed to build
error: 6 dependencies of derivation '/nix/store/8flyqgxmsg74q6w3fr52wqy67cnih52l-piper-tts-1.3.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vml8jg7z0y4f6svqwk0srjqsj04xcvgs-calibre-8.13.0.drv' failed to build
error: 5 dependencies of derivation '/nix/store/3vdi5a36m00pkmprkh2r1q63i897dc69-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qymbkc884dclmfqi0rf99iq176by69vl-calibre-8.13.0-fish-completions.drv' failed to build
error: 5 dependencies of derivation '/nix/store/x61nmrsf7ja0fr6aa72dw2r00swxxk2l-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7isda85fran60v2s5cy1xa84mjzyxkka-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2da2p3gmsdw8vyij43606np4p7657107-hm_fontconfigconf.d10hmfonts.conf.drv' failed to build
error: 5 dependencies of derivation '/nix/store/ry5lp74zy3r0xndchlj49cm20axpk5ch-veilfear-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6a74048znzb7nw88hc6m2rxl4y03nc1c-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wz8b4mf7ii3qxd0nhxlspd9pd52sygpn-hm_.manpath.drv' failed to build
error: 6 dependencies of derivation '/nix/store/vqzfd3qmsvc2ga8909dhnylf1g759yz3-home-manager-files.drv' failed to build
error: 7 dependencies of derivation '/nix/store/m0czp3y8gcfcpqgvi59d4jzf9mrmhczx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a6klwbzwwxa1g8nrx7ppxwlavz985fwr-unit-home-manager-veilfear.service.drv' failed to build
error: 6 dependencies of derivation '/nix/store/5j3wb23y7nx688qd4vi2qcwns1m3aad8-system-units.drv' failed to build
error: 10 dependencies of derivation '/nix/store/lcrr1ddn60dniya9y12ix2qpwka8frap-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vgc346s67fjchbpjhj8djwan32vgcmw9-nixos-system-Nix-graphical-workstation-25.11.20251105.dirty.drv' failed to build
```
Found "workaround" for now at least.

`cd pkgs/development/cuda-modules/packages/`
`cuda_cudart.nix ->`  `++ lib.optionals (cuda_compat.meta.available or false) [ cuda_compat ];`
`autoAddCudaCompatRunpath/package.nix` -> `enableHook = cuda_compat.meta.available or false;`

Removing `cuda_compat.meta.available` "resolve" issue, but I'm faced with another error, related to firefox. Doubt it's relevant to my cuda issue.

Firefox error
```shell
┃ error: output '/nix/store/slrjxpwsyalvwq8w4lpc1dhfx93nniq0-firefox-144.0.2' is not allowed to refer to the following paths:
┃          /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0
┣━ Dependency Graph:
```
