From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miro: use nixpkgs libraries
Date: Tue, 03 Nov 2026 15:41:40 +0000
Message-ID: <582727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582727
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Tell it to link to Nixpkgs-built libraries rather than the static vendored ones. Fixes brotli stuff. The ones commented out are not available in nixpkgs.
#578375
```
❯ ldd result/bin/.miro-pdf-wrapped
        linux-vdso.so.1 (0x000072c7c695a000)
        libstdc++.so.6 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libstdc++.so.6 (0x000072c7c4a00000)
        libfontconfig.so.1 => /nix/store/p3y4rk4gjnhs80339qq7jixjbhplqc16-fontconfig-2.18.3-lib/lib/libfontconfig.so.1 (0x000072c7c68d3000)
        libfreetype.so.6 => /nix/store/zj7yb55h1zpmxmw6dp817n6y0370wji0-freetype-2.14.3/lib/libfreetype.so.6 (0x000072c7c4d13000)
        libgumbo.so.4 => /nix/store/wfbykd7jimvxh1cjv0qks7visfgkxqlb-gumbo-0.14.1/lib/libgumbo.so.4 (0x000072c7c687c000)
        libharfbuzz.so.0 => /nix/store/wny32h9l38jf8qw8rhhjfak9zbcgwkym-harfbuzz-14.5.1/lib/libharfbuzz.so.0 (0x000072c7c487c000)
        libjbig2dec.so.0 => /nix/store/241psni8gvnllp7mjjgwqacr8mw0039v-jbig2dec-0.20/lib/libjbig2dec.so.0 (0x000072c7c6858000)
        liblcms2.so.2 => /nix/store/nkx33y7l8w9rfn3dw3p2d82q6mvk49i6-lcms2-2.19.1/lib/liblcms2.so.2 (0x000072c7c480c000)
        libjpeg.so.62 => /nix/store/aliq9nclm4w66msq9mkjhhv2lg98al2c-libjpeg-turbo-3.2.0/lib/libjpeg.so.62 (0x000072c7c4735000)
        libopenjp2.so.7 => /nix/store/mg0l0ca5jg3f4sqjv6f25c4dk9d81mk7-openjpeg-2.5.4/lib/libopenjp2.so.7 (0x000072c7c46b8000)
        libleptonica.so.6 => /nix/store/wgchr6fswkdmfigfc4rsmwh5h3n9pm10-leptonica-1.87.0/lib/libleptonica.so.6 (0x000072c7c4200000)
        libtesseract.so.5 => /nix/store/djfdjhzmdmczy17knr21f0d43kq4xrra-tesseract-5.5.3/lib/libtesseract.so.5 (0x000072c7c3c00000)
        libbrotlidec.so.1 => /nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib/lib/libbrotlidec.so.1 (0x000072c7c6846000)
        libbrotlienc.so.1 => /nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib/lib/libbrotlienc.so.1 (0x000072c7c45f9000)
        libgcc_s.so.1 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x000072c7c6818000)
        libm.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libm.so.6 (0x000072c7c40df000)
        libc.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 (0x000072c7c3800000)
        libEGL.so.1 => /nix/store/wwfxbskbriy9w5cyabx4z2sdak6n6jvs-libglvnd-1.7.0/lib/libEGL.so.1 (0x000072c7c4cfc000)
        libxkbcommon.so.0 => /nix/store/mp9krn4yrm1hwh657y1aa2jv0x97fbin-libxkbcommon-1.13.2/lib/libxkbcommon.so.0 (0x000072c7c4598000)
        libX11.so.6 => /nix/store/d6ygipmny4pw7h61b255yafbnvqjbmnx-libx11-1.8.14/lib/libX11.so.6 (0x000072c7c3aa7000)
        libX11-xcb.so.1 => /nix/store/d6ygipmny4pw7h61b255yafbnvqjbmnx-libx11-1.8.14/lib/libX11-xcb.so.1 (0x000072c7c6811000)
        libXcursor.so.1 => /nix/store/12c7cfgyy0mrwya6vizqs6bzfvp4fgdc-libxcursor-1.2.3/lib/libXcursor.so.1 (0x000072c7c4cee000)
        libXi.so.6 => /nix/store/3wp2a2rafjwa3amvbp66l9l529a7sbg9-libxi-1.8.4/lib/libXi.so.6 (0x000072c7c4cd9000)
        libxcb.so.1 => /nix/store/d5dsf0h0r0fpi48rgvi7hmnac3mzj2s8-libxcb-1.17.0/lib/libxcb.so.1 (0x000072c7c456c000)
        libwayland-client.so.0 => /nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib/libwayland-client.so.0 (0x000072c7c4cc4000)
        libwayland-egl.so.1 => /nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib/libwayland-egl.so.1 (0x000072c7c4cbf000)
        libvulkan.so.1 => /nix/store/la62431p5qf1ggr3rdzql9dksv5fhicc-vulkan-loader-1.4.363.0/lib/libvulkan.so.1 (0x000072c7c403a000)
        /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x000072c7c695c000)
        libexpat.so.1 => /nix/store/7rx5im6jbgyfhrl0lc0kyxd9yf14rdxc-expat-2.9.0/lib/libexpat.so.1 (0x000072c7c4538000)
        libpthread.so.0 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libpthread.so.0 (0x000072c7c4533000)
        libbz2.so.1 => /nix/store/zx4ag3v11v9rl0iqvg6vzbpflzlg0dk2-bzip2-1.0.8/lib/libbz2.so.1 (0x000072c7c451e000)
        libpng16.so.16 => /nix/store/f0x9fvndvxhjcr6ggbl0di49ba5alfzm-libpng-apng-1.6.59/lib/libpng16.so.16 (0x000072c7c3a67000)
        libglib-2.0.so.0 => /nix/store/ddqbzpn77xmi900rj1a7wy8b5lbwm4ay-glib-2.88.3/lib/libglib-2.0.so.0 (0x000072c7c3693000)
        libgraphite2.so.3 => /nix/store/f3zwjyjpb0qjjv1m1b8mszlskycl6r76-graphite2-1.3.15/lib/libgraphite2.so.3 (0x000072c7c400d000)
        libgif.so.7 => /nix/store/w31zgyvxajp9sxi12h57cyyqwk473w08-giflib-6.1.3/lib/libgif.so.7 (0x000072c7c3a5a000)
        libtiff.so.6 => /nix/store/3qkanq69zl9vrxbk0j38mdpr6fw0likc-libtiff-4.7.2/lib/libtiff.so.6 (0x000072c7c35e4000)
        libwebp.so.7 => /nix/store/48jp3zrc8rsgn441kfrk0dfx3n11ph26-libwebp-1.6.0/lib/libwebp.so.7 (0x000072c7c352e000)
        libwebpmux.so.3 => /nix/store/48jp3zrc8rsgn441kfrk0dfx3n11ph26-libwebp-1.6.0/lib/libwebpmux.so.3 (0x000072c7c3a4c000)
        libarchive.so.13 => /nix/store/wqqc647lmjjs970cyk7ai36qxbiwgzsv-libarchive-3.8.9-lib/lib/libarchive.so.13 (0x000072c7c344c000)
        libcurl.so.4 => /nix/store/p9i1b7jgfj4fl5bx557jnwbdsafl434i-curl-8.22.0/lib/libcurl.so.4 (0x000072c7c3327000)
        libgomp.so.1 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libgomp.so.1 (0x000072c7c32cf000)
        libbrotlicommon.so.1 => /nix/store/b8g0didzv422qhw67dh67wldkc9wkpdf-brotli-1.2.0-lib/lib/libbrotlicommon.so.1 (0x000072c7c3a29000)
        libGLdispatch.so.0 => /nix/store/wwfxbskbriy9w5cyabx4z2sdak6n6jvs-libglvnd-1.7.0/lib/libGLdispatch.so.0 (0x000072c7c3215000)
        libXrender.so.1 => /nix/store/nrqgpz0cvlyd3kxl8sd858yn01l3l001-libxrender-0.9.13/lib/libXrender.so.1 (0x000072c7c3a1d000)
        libXfixes.so.3 => /nix/store/nmazql7qnldjj5bwaldiyaw2hgbz7aha-libxfixes-6.0.2/lib/libXfixes.so.3 (0x000072c7c320d000)
        libXext.so.6 => /nix/store/0c701ppqas1m3ldi0l7yzgbjqzc4i0xa-libxext-1.3.7/lib/libXext.so.6 (0x000072c7c31f8000)
        libXau.so.6 => /nix/store/anh1ib7l6ksrwr45kiwgz906vfi0vr5x-libxau-1.0.12/lib/libXau.so.6 (0x000072c7c31f2000)
        libXdmcp.so.6 => /nix/store/zfls1iw1bpglz5w2lqg3b8mjay1hg7dr-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x000072c7c31ea000)
        libffi.so.8 => /nix/store/pfds9zw10xksh0zr7qplqg1lj9avs2gz-libffi-3.8.0/lib/libffi.so.8 (0x000072c7c31d3000)
        libdl.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libdl.so.2 (0x000072c7c31ce000)
        libz.so.1 => /nix/store/ji36842higmp6b06hbbpmzbd59g1c07c-zlib-1.3.2/lib/libz.so.1 (0x000072c7c31af000)
        libpcre2-8.so.0 => /nix/store/p5dwcn4wpyjmhnnzj6iwwwjynyc6yif0-pcre2-10.49/lib/libpcre2-8.so.0 (0x000072c7c30fd000)
        libdeflate.so.0 => /nix/store/39nhjpfdlqkfv14fh65ch7a52r76zq0r-libdeflate-1.26/lib/libdeflate.so.0 (0x000072c7c30e4000)
        libLerc.so.4 => /nix/store/xj39gifjxb531dk7rfkld0sg4wfz6w3q-lerc-4.2.0/lib/libLerc.so.4 (0x000072c7c3018000)
        liblzma.so.5 => /nix/store/3xaspbv6nwvihmc3ybmlv0wjjksvpamq-xz-5.8.4/lib/liblzma.so.5 (0x000072c7c2fe4000)
        libzstd.so.1 => /nix/store/f5r77q40xh7rj30dfkajv8y6jwbf4xh2-zstd-1.5.7/lib/libzstd.so.1 (0x000072c7c2f0d000)
        libsharpyuv.so.0 => /nix/store/48jp3zrc8rsgn441kfrk0dfx3n11ph26-libwebp-1.6.0/lib/libsharpyuv.so.0 (0x000072c7c2f03000)
        libcrypto.so.3 => /nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib/libcrypto.so.3 (0x000072c7c2800000)
        libacl.so.1 => /nix/store/3hk1ngk4hsk4s53v2s7sg096irdania4-acl-2.4.0/lib/libacl.so.1 (0x000072c7c2ef5000)
        libxml2.so.16 => /nix/store/m5s1ak7s1swmhmy64yqvya342g0603s7-libxml2-2.15.4/lib/libxml2.so.16 (0x000072c7c26a9000)
        libnghttp3.so.9 => /nix/store/p40lblcsw1qwzqja83rfdpq0l15w4xv7-nghttp3-1.18.0/lib/libnghttp3.so.9 (0x000072c7c2ec3000)
        libngtcp2_crypto_ossl.so.0 => /nix/store/2b7h6rnav6a0s6npjk8y76f6rjs86lvw-ngtcp2-1.23.0/lib/libngtcp2_crypto_ossl.so.0 (0x000072c7c2eb4000)
        libngtcp2.so.16 => /nix/store/2b7h6rnav6a0s6npjk8y76f6rjs86lvw-ngtcp2-1.23.0/lib/libngtcp2.so.16 (0x000072c7c2644000)
        libnghttp2.so.14 => /nix/store/2aw3zp99m9jc250ajl42rhaankp2kjav-nghttp2-1.70.0-lib/lib/libnghttp2.so.14 (0x000072c7c2612000)
        libidn2.so.0 => /nix/store/00fs4zz9c0jjcvs62wg39b91dydz7zqb-libidn2-2.3.8/lib/libidn2.so.0 (0x000072c7c25e0000)
        libssh2.so.1 => /nix/store/hy7qsmyk9nbhcylcxbsf2aapsx8c6khb-libssh2-1.11.1/lib/libssh2.so.1 (0x000072c7c2594000)
        libpsl.so.5 => /nix/store/njx84z0ra0xj8498l67y4yczhkg7wca7-libpsl-0.21.5/lib/libpsl.so.5 (0x000072c7c2e9e000)
        libssl.so.3 => /nix/store/lazac5vw20j0pyahzbaxz8z8hyf7m9zf-openssl-3.5.9/lib/libssl.so.3 (0x000072c7c246f000)
        libgssapi_krb5.so.2 => /nix/store/qbvmi6qgfw0ipjvfndy9f6k69rnip42m-krb5-1.22.2-lib/lib/libgssapi_krb5.so.2 (0x000072c7c2414000)
        libunistring.so.5 => /nix/store/bx7jdvkba26sy20ryr4l617qqmzj9hff-libunistring-1.4.2/lib/libunistring.so.5 (0x000072c7c2226000)
        libkrb5.so.3 => /nix/store/qbvmi6qgfw0ipjvfndy9f6k69rnip42m-krb5-1.22.2-lib/lib/libkrb5.so.3 (0x000072c7c2143000)
        libk5crypto.so.3 => /nix/store/qbvmi6qgfw0ipjvfndy9f6k69rnip42m-krb5-1.22.2-lib/lib/libk5crypto.so.3 (0x000072c7c2113000)
        libcom_err.so.3 => /nix/store/qbvmi6qgfw0ipjvfndy9f6k69rnip42m-krb5-1.22.2-lib/lib/libcom_err.so.3 (0x000072c7c210d000)
        libkrb5support.so.0 => /nix/store/qbvmi6qgfw0ipjvfndy9f6k69rnip42m-krb5-1.22.2-lib/lib/libkrb5support.so.0 (0x000072c7c20fe000)
        libkeyutils.so.1 => /nix/store/djf269aylbphr1ynvd52nh3dana5jh91-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x000072c7c20f7000)
        libresolv.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libresolv.so.2 (0x000072c7c20e2000)
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582727
base-commit: 3a69d275686c1643b02dfd718b495b109f5f5b80
