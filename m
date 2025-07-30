From: "anuragcanva" <anuragcanva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium: emojis with ZWJ are not rendering as single emoji in chromium 135
Date: Wed, 30 Jul 2025 11:51:23 +0000
Message-ID: <429581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429581
X-GitHub-Login: anuragcanva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Chromium, at least since version 135.0.7049.114 sourced from nix (https://www.nixhub.io/packages/chromium nixpkgs/29335f23bea5e34228349ea739f31ee79e267b88#chromium), when installed on Ubuntu 22.04.1, doesn't render the emojis with ZWJ properly.

I have narrowed down the problem to a CSS property `font-feature-settings: "liga" 0;` and reported the [bug](https://issues.chromium.org/issues/431534106) to the
Chromium team, but they couldn't reproduce the error in Google Chrome, so they haven't investigated further. After that, I tested the same in Chromium from Ubuntu's official snap and also on Chromium from Google's repo on Mac, and the emojis were rendering properly.

https://github.com/user-attachments/assets/03ccbd73-b266-4389-9464-ac05b6cd30cd
https://github.com/user-attachments/assets/06c8d6c9-81c8-449f-bc14-32458b2a1010

So I suspect there is some dependency used in the Chromium Nix package that is causing this.

### Steps to reproduce

1. Open https://codepen.io/anuraggupta/pen/PwqVMZX
2. Click the toggle button
3. Observe that the emojis with ZWJ aren't rendered as 1 emoji.

https://codepen.io/anuraggupta/pen/PwqVMZX

### Expected behaviour

Emojis with ZWJ should render as a single emoji

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

these 38 paths will be fetched (63.95 MiB download, 303.85 MiB unpacked):
  /nix/store/dyizbk50iglbibrbwbgw2mhgskwb6ham-acl-2.3.2
  /nix/store/vlgwyb076hkz7yv96sjnj9msb1jn1ggz-attr-2.5.2
  /nix/store/pa7plncc30fhm909bis9haakh7gi0qbl-bash-interactive-5.2p37
  /nix/store/22qnvg3zddkf7rbpckv676qpsc2najv9-binutils-2.43.1
  /nix/store/23j515bg7lgis34f0jkm9j6g00dpp2sh-binutils-2.43.1-lib
  /nix/store/1mv8pj4nxwnd9bbxshljc9p4cnl3rakj-binutils-wrapper-2.43.1
  /nix/store/yyfzan4mn874v885jy6fs598gjb31c4l-bzip2-1.0.8-bin
  /nix/store/9m68vvhnsq5cpkskphgw84ikl9m6wjwp-coreutils-9.5
  /nix/store/lr3cvmq5ahqcj29p8c6m0fdl1y8krc86-diffutils-3.10
  /nix/store/wg9gg3zkwcqhyycj0vkfnhgk5a4z9faq-ed-1.20.2
  /nix/store/fcqfyri9kljs5jd7h556f004qmci1qin-expand-response-params
  /nix/store/p751fjd81h3926ivxsq0x20lz5j7yscc-file-5.45
  /nix/store/vc2d1bfy1a5y1195nq7k6p0zcm6q89nx-findutils-4.10.0
  /nix/store/3p3fwczck2yn1wwfjnymzkz8w11vbvg7-gawk-5.3.1
  /nix/store/yg4ahy7gahx91nq80achmzilrjyv0scj-gcc-13.3.0
  /nix/store/gnd8f9h2ycxrfrvrga508c4n9cxy6720-gcc-wrapper-13.3.0
  /nix/store/2kiskq24j06g4qw3xs8zsy2dkawh4gxk-glibc-2.40-66-bin
  /nix/store/81awch8mhqanda1vy0c09bflgra4cxh0-glibc-2.40-66-dev
  /nix/store/8k19h07hh2g1w5kp5yglzddswnvdmxpy-gmp-6.3.0
  /nix/store/dsxb6qvi21bzy21c98kb71wfbdj4lmz7-gmp-with-cxx-6.3.0
  /nix/store/d8qbcrirc6jidfacy0qa50zy07i15xcz-gnu-config-2024-01-01
  /nix/store/qjsj5vnbfpbg6r7jhd7znfgmcy0arn8n-gnugrep-3.11
  /nix/store/m3da56j3r7h4hp0kr8v1xsnk16x900yf-gnumake-4.4.1
  /nix/store/3ks7b6p43dpvnlnxgvlcy2jaf1np37p2-gnused-4.9
  /nix/store/pmg7hw4ar16dhx5hk6jswvxy349wzsm7-gnutar-1.35
  /nix/store/nc394xps4al1r99ziabqvajbkrhxr5b7-gzip-1.13
  /nix/store/q57zi48njdcgxy4n8d5lm5pf746drc8f-isl-0.20
  /nix/store/pbjp09wrnbklrfy7n2h5qix15fl5ylhj-libmpc-1.3.1
  /nix/store/dvsai0ym9czjl5mcsarcdwccb70615n4-linux-headers-6.10
  /nix/store/b75dbfz0gria25kn2qlfpnmp39h31spw-mpfr-4.2.1
  /nix/store/z7ndn3k8zfjrf713gq443q7a2ixzaab5-ncurses-6.4.20221231
  /nix/store/awqcpa8shpdcjavdzdv9l8hxijck5wrm-nix-info
  /nix/store/zfjv48ikkqn3yhi8zi7lvqvxyscbg87n-patch-2.7.6
  /nix/store/9wwkzvmrlv43y71rbw8sbh9bamc62a16-patchelf-0.15.0
  /nix/store/53rkjnnkbgg8pfn6ffpcdx4xbrl98yh8-readline-8.2p13
  /nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux
  /nix/store/i9ymkbklv1q9yzl7wwx7300wbkqdln0r-update-autotools-gnu-config-scripts-hook
  /nix/store/rbns8mzghhqxih4hj2js4mb4s6ivy5d1-xz-5.6.3-bin
copying path '/nix/store/3p3fwczck2yn1wwfjnymzkz8w11vbvg7-gawk-5.3.1' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/d8qbcrirc6jidfacy0qa50zy07i15xcz-gnu-config-2024-01-01' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/vlgwyb076hkz7yv96sjnj9msb1jn1ggz-attr-2.5.2' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/yyfzan4mn874v885jy6fs598gjb31c4l-bzip2-1.0.8-bin' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/wg9gg3zkwcqhyycj0vkfnhgk5a4z9faq-ed-1.20.2' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/fcqfyri9kljs5jd7h556f004qmci1qin-expand-response-params' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/p751fjd81h3926ivxsq0x20lz5j7yscc-file-5.45' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/qjsj5vnbfpbg6r7jhd7znfgmcy0arn8n-gnugrep-3.11' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/m3da56j3r7h4hp0kr8v1xsnk16x900yf-gnumake-4.4.1' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/3ks7b6p43dpvnlnxgvlcy2jaf1np37p2-gnused-4.9' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/nc394xps4al1r99ziabqvajbkrhxr5b7-gzip-1.13' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/dvsai0ym9czjl5mcsarcdwccb70615n4-linux-headers-6.10' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/z7ndn3k8zfjrf713gq443q7a2ixzaab5-ncurses-6.4.20221231' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/9wwkzvmrlv43y71rbw8sbh9bamc62a16-patchelf-0.15.0' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/rbns8mzghhqxih4hj2js4mb4s6ivy5d1-xz-5.6.3-bin' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/2kiskq24j06g4qw3xs8zsy2dkawh4gxk-glibc-2.40-66-bin' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/23j515bg7lgis34f0jkm9j6g00dpp2sh-binutils-2.43.1-lib' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/8k19h07hh2g1w5kp5yglzddswnvdmxpy-gmp-6.3.0' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/dsxb6qvi21bzy21c98kb71wfbdj4lmz7-gmp-with-cxx-6.3.0' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/i9ymkbklv1q9yzl7wwx7300wbkqdln0r-update-autotools-gnu-config-scripts-hook' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/zfjv48ikkqn3yhi8zi7lvqvxyscbg87n-patch-2.7.6' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/q57zi48njdcgxy4n8d5lm5pf746drc8f-isl-0.20' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/b75dbfz0gria25kn2qlfpnmp39h31spw-mpfr-4.2.1' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/pbjp09wrnbklrfy7n2h5qix15fl5ylhj-libmpc-1.3.1' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/dyizbk50iglbibrbwbgw2mhgskwb6ham-acl-2.3.2' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/22qnvg3zddkf7rbpckv676qpsc2najv9-binutils-2.43.1' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/pmg7hw4ar16dhx5hk6jswvxy349wzsm7-gnutar-1.35' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/9m68vvhnsq5cpkskphgw84ikl9m6wjwp-coreutils-9.5' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/53rkjnnkbgg8pfn6ffpcdx4xbrl98yh8-readline-8.2p13' from 's3://nix-private-cache-us-east-1.canva-build.com'...
copying path '/nix/store/81awch8mhqanda1vy0c09bflgra4cxh0-glibc-2.40-66-dev' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/yg4ahy7gahx91nq80achmzilrjyv0scj-gcc-13.3.0' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/1mv8pj4nxwnd9bbxshljc9p4cnl3rakj-binutils-wrapper-2.43.1' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/lr3cvmq5ahqcj29p8c6m0fdl1y8krc86-diffutils-3.10' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/vc2d1bfy1a5y1195nq7k6p0zcm6q89nx-findutils-4.10.0' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/pa7plncc30fhm909bis9haakh7gi0qbl-bash-interactive-5.2p37' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/awqcpa8shpdcjavdzdv9l8hxijck5wrm-nix-info' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/gnd8f9h2ycxrfrvrga508c4n9cxy6720-gcc-wrapper-13.3.0' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
copying path '/nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux' from 'https://nix-cache.prod.devbox.in.canva-cloud.com'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-1033-aws, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixpkgs-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

### Notify maintainers

@networkException , @emilylange
---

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429581
