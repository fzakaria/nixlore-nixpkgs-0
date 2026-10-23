From: "slipperynjittery" <slipperynjittery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: doesn't start after updating to `26.11.20261001`
Date: Fri, 23 Oct 2026 22:44:37 +0000
Message-ID: <575803.c6376217054@nixpkgs.nixlore.dev>
In-Reply-To: <575803@nixpkgs.nixlore.dev>
References: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803#issuecomment-6376217054
X-GitHub-Login: slipperynjittery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that I have a somewhat similar issue, but in my case it's hyprpolkitagent which is failing to start, which seems to be due to loading glibc 2.42, whereas mesa 26.2.5 requires glibc 2.43...

```
Oct 24 08:56:02 namek hyprpolkitagent[1521]: MESA-LOADER: failed to open dri: /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libm.so.6: version `GLIBC_2.43' not found (required by /nix/store/457mqa9dsvw9cnmi6pr06zjy1ib0iic4-mesa-26.2.5/lib/libgallium-26.2.5.so) (search paths /run/opengl-driver/lib/gbm, suffix _gbm)
Oct 24 08:56:02 namek hyprpolkitagent[1521]: ERR from aquamarine ]: Couldn't open a GBM device at fd 11
Oct 24 08:56:02 namek hyprpolkitagent[1521]: ERR from aquamarine ]: Cannot create a GBM Allocator: gbm failed to create a device.
```

EDIT: for me, libgallium 26.2.5 has a dependency on glibc 2.43 because of the following (makes sense, since it couldn't load libm...):
```
strings 457mqa9dsvw9cnmi6pr06zjy1ib0iic4-mesa-26.2.5/lib/libgallium-26.2.5.so | rg -i glibc_2.43
acosf@GLIBC_2.43
atan2f@GLIBC_2.43
asinf@GLIBC_2.43
GLIBC_2.43
```

```objdump -x``` shows libgallium's RUNPATH contains glibc 2.44:
```
  RUNPATH              /nix/store/mr6cbi3rdy6w5y4cd6875gf4y0pqn0jf-llvm-21.1.8-lib/lib:/nix/store/bvfkqam1y3zmsb3k41iml0zwx13sknjl-elfutils-0.195/lib:/nix/store/7rx5im6jbgyfhrl0lc0kyxd9yf14rdxc-expat-2.9.0/lib:/nix/store/f5bymphw4ci3j34w3iw63v32pqpkxkjf-libdrm-2.4.134/lib:/nix/store/rck9w8gj3r2w2z1xpw15g1fvpzi8iz9h-libx11-1.8.13/lib:/nix/store/d5dsf0h0r0fpi48rgvi7hmnac3mzj2s8-libxcb-1.17.0/lib:/nix/store/v4j317f11g4px2cc4ad7cldqkn0wdbqz-libxshmfence-1.3.3/lib:/nix/store/0lalp8bqwbvxkrqmvsawagzx2w18w4h5-lm-sensors-3.6.2/lib:/nix/store/f5r77q40xh7rj30dfkajv8y6jwbf4xh2-zstd-1.5.7/lib:/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib:/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib:/nix/store/aj8kinwyd2whhs3xg4b2p6j6dd9w6x56-vulkan-loader-1.4.363.0/lib
```

But hyprpolkitagent has it's own RUNPATH which I guess is taking precedence (I'm not a systems programmer so I'm not really savvy as to how this stuff works):
```
  RUNPATH              /nix/store/brq3rfsffqs1gf7xb6kk3a0c6471g1qh-hyprutils-0.14.0+date=2026-08-11_c157fe1/lib:/nix/store/242rlrq7j6v56r6y84zzzy9yny6bwzw3-hyprtoolkit-0.5.4+date=2026-08-11_be487c4/lib:/nix/store/scw2w86511nai0fvx7hhcj9lr8rbrigf-pixman-0.46.4/lib:/nix/store/wjvib527dhnf4w04m1axnjv05yr60jn3-glib-2.88.1/lib:/nix/store/8ymy84cvrzpdqhlakk3ala88594nv4dn-cairo-1.18.4/lib:/nix/store/22ki0rw437igbwgq02ln3h6mi7brzf7x-harfbuzz-13.2.1/lib:/nix/store/j0b8c1mqjk22zwqzgl8zcgcghfzmfrap-pango-1.57.1/lib:/nix/store/yn0rhgsnnkx8rfn6lmnnb179j6h2mmp1-libdrm-2.4.134/lib:/nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib:/nix/store/sl1pkmdl48mfqgahr8mf8a2vsnpiwzib-hyprgraphics-0.5.1+date=2026-08-11_7c895c4/lib:/nix/store/ncv30f4al9g4w0cy4pbgrn53pg6hkq70-hyprlang-0.6.8+date=2026-08-11_9508458/lib:/nix/store/lyghqcidy0km1aha30s095kznzppryi5-aquamarine-0.14.0+date=2026-08-11_f3d1804/lib:/nix/store/w1n6bwp0g0lmn7g4j46avscya2055225-sdbus-cpp-2.2.1/lib:/nix/store/hbg7ib0c60pn7hi8sx7w5yvs8yfahwgw-systemd-261.1/lib:/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib:/nix/store/lv6lq05xay6zr2lbchz47zs8yrza3y86-gcc-16.2.0-lib/lib
```
