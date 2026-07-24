From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wayprompt
Date: Fri, 24 Jul 2026 09:25:50 +0000
Message-ID: <545176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545176
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```sh
nix shell nixpkgs#wayprompt
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338842492

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q7qfi1xyaan8gkvzqjszzyw7fdhqddiv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
zig build flags: -j16 --system /nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages -Dcpu=baseline --release=safe
/nix/store/vx4d3ai927jq0bf7m7cwgsrzjbxzm9r1-zig-0.13.0/bin/zig build-exe -ODebug -Mroot=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220687c8c47a48ba285d26a05600f8700d37fc637e223ced3aa8324f3650bf52242/src/scanner.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.ajYuUjYP2b --name zig-wayland-scanner --listen=- 
wayland-scanner private-code //nix/store/ibb371psgjd6bccrqvfrjv49bpvm6jdm-wayland-protocols-1.49/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml /build/source/.zig-cache/o/83c753b3cb75a5606aaa2639407e371e/xdg-shell-protocol.c 
wayland-scanner private-code protocol/wlr-layer-shell-unstable-v1.xml /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c 
wayland-scanner private-code //nix/store/ibb371psgjd6bccrqvfrjv49bpvm6jdm-wayland-protocols-1.49/share/wayland-protocols/unstable/tablet/tablet-unstable-v2.xml /build/source/.zig-cache/o/08c6c609baa2581c7edfecda37008b9c/tablet-unstable-v2-protocol.c 
wayland-scanner private-code //nix/store/ibb371psgjd6bccrqvfrjv49bpvm6jdm-wayland-protocols-1.49/share/wayland-protocols/staging/cursor-shape/cursor-shape-v1.xml /build/source/.zig-cache/o/56e568052be111699382ff41ae43c6d9/cursor-shape-v1-protocol.c 
/build/source/.zig-cache/o/e2806ac68e07e532ed9a724a8e4441c8/zig-wayland-scanner -o /build/source/.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland.zig -i /nix/store/1gqf6ahx7qbzaparrkz0q6dzdfw7bkli-wayland-scanner-1.26.0/share/wayland/wayland.xml -i /build/source/protocol/wlr-layer-shell-unstable-v1.xml -i /nix/store/ibb371psgjd6bccrqvfrjv49bpvm6jdm-wayland-protocols-1.49/share/wayland-protocols/stable/xdg-shell/xdg-shell.xml -i /nix/store/ibb371psgjd6bccrqvfrjv49bpvm6jdm-wayland-protocols-1.49/share/wayland-protocols/staging/cursor-shape/cursor-shape-v1.xml -i /nix/store/ibb371psgjd6bccrqvfrjv49bpvm6jdm-wayland-protocols-1.49/share/wayland-protocols/unstable/tablet/tablet-unstable-v2.xml -g wp_cursor_shape_manager_v1 1 -g wl_compositor 5 -g wl_shm 1 -g zwlr_layer_shell_v1 3 -g wl_seat 8 -g wl_output 4 
/nix/store/vx4d3ai927jq0bf7m7cwgsrzjbxzm9r1-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/83c753b3cb75a5606aaa2639407e371e/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/56e568052be111699382ff41ae43c6d9/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/08c6c609baa2581c7edfecda37008b9c/tablet-unstable-v2-protocol.c -I/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/include -L/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/lib -lfcft -I/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/include -L/nix/store/bn21gzsggp8dvzfizi3nhhmz0s555ybq-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/include/pixman-1 -L/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon --dep build_options -Mroot=/build/source/src/wayprompt-pinentry.zig -Mwayland=/build/source/.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland.zig -Mini=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.ajYuUjYP2b --name pinentry-wayprompt -fno-PIE --listen=- 
/nix/store/vx4d3ai927jq0bf7m7cwgsrzjbxzm9r1-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/83c753b3cb75a5606aaa2639407e371e/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/56e568052be111699382ff41ae43c6d9/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/08c6c609baa2581c7edfecda37008b9c/tablet-unstable-v2-protocol.c -I/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/include -L/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/lib -lfcft -I/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/include -L/nix/store/bn21gzsggp8dvzfizi3nhhmz0s555ybq-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/include/pixman-1 -L/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon -Mroot=/build/source/src/wayprompt-cli.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -Mwayland=/build/source/.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland.zig -Mini=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.ajYuUjYP2b --name wayprompt -fno-PIE --listen=- 
install
+- install wayprompt
   +- zig build-exe wayprompt ReleaseSafe native-native 2 errors
.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland_server.zig:371:36: error: use of undeclared identifier 'Error'
.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland_server.zig:421:45: error: use of undeclared identifier 'Error'
error: the following command failed with 2 compilation errors:
/nix/store/vx4d3ai927jq0bf7m7cwgsrzjbxzm9r1-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/83c753b3cb75a5606aaa2639407e371e/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/56e568052be111699382ff41ae43c6d9/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/08c6c609baa2581c7edfecda37008b9c/tablet-unstable-v2-protocol.c -I/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/include -L/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/lib -lfcft -I/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/include -L/nix/store/bn21gzsggp8dvzfizi3nhhmz0s555ybq-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/include/pixman-1 -L/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon -Mroot=/build/source/src/wayprompt-cli.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -Mwayland=/build/source/.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland.zig -Mini=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.ajYuUjYP2b --name wayprompt -fno-PIE --listen=- 
install
+- install pinentry-wayprompt
   +- zig build-exe pinentry-wayprompt ReleaseSafe native-native 2 errors
.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland_server.zig:371:36: error: use of undeclared identifier 'Error'
.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland_server.zig:421:45: error: use of undeclared identifier 'Error'
error: the following command failed with 2 compilation errors:
/nix/store/vx4d3ai927jq0bf7m7cwgsrzjbxzm9r1-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/include -L/nix/store/msjil83s4z6f0h373c8q4fm7rkhjax46-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/83c753b3cb75a5606aaa2639407e371e/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/56e568052be111699382ff41ae43c6d9/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/08c6c609baa2581c7edfecda37008b9c/tablet-unstable-v2-protocol.c -I/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/include -L/nix/store/pq9cqg1pbik2v38liybj2dias559m40z-fcft-3.3.3/lib -lfcft -I/nix/store/gxwk0j6mpbm0xav65bhdi3adfy1n9pr9-libxkbcommon-1.13.2-dev/include -L/nix/store/bn21gzsggp8dvzfizi3nhhmz0s555ybq-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/include/pixman-1 -L/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon --dep build_options -Mroot=/build/source/src/wayprompt-pinentry.zig -Mwayland=/build/source/.zig-cache/o/e32624c9fbbd18be60efaeebb3243615/wayland.zig -Mini=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/9liv0sin1q7fm8jr9niic0hwapmnva3w-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.ajYuUjYP2b --name pinentry-wayprompt -fno-PIE --listen=- 
Build Summary: 12/17 steps succeeded; 2 failed (disable with --summary none)
install transitive failure
+- install wayprompt transitive failure
|  +- zig build-exe wayprompt ReleaseSafe native-native 2 errors
+- install pinentry-wayprompt transitive failure
   +- zig build-exe pinentry-wayprompt ReleaseSafe native-native 2 errors
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/e80d17c21104f63fea1ac14f3f246b60/build /nix/store/vx4d3ai927jq0bf7m7cwgsrzjbxzm9r1-zig-0.13.0/bin/zig /build/source /build/source/.zig-cache /build/tmp.ajYuUjYP2b --seed 0x4854b263 -Z4cc3750e72bfcfc9 -j16 --system -Dcpu=baseline --release=safe --verbose
```

### Additional context

https://git.sr.ht/~leon_plickat/wayprompt hasn’t received any updates in close to two years now.
It depends on Zig 0.13 to build.

Zig 0.12 was [dropped](https://github.com/NixOS/nixpkgs/pull/434644) from nixpkgs on 25.11.

If Zig 0.13 is planned to be dropped on 26.11, I’d appreciate some comment about it; I’d like to approach the author to appraise them of the situation.

Thanks a bunch!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260724.5f2940b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/r32n87ap8j6v0h98jvd9ifbaar8snvqf-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545176
