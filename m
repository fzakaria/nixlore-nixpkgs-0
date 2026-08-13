From: "Positrone311" <Positrone311@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pcsx2-2.6.3
Date: Thu, 13 Aug 2026 20:45:41 +0000
Message-ID: <552417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552417
X-GitHub-Login: Positrone311
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

have pcsx2 in your system packages and try to build after updating to latest nixos-unstable commit https://github.com/NixOS/nixpkgs/commit/0e251e24a4f24e036a084b6b4b2d2491af4167f4

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341798669

### Relevant log output

```console
error: Cannot build '/nix/store/169kn96wbzd7aamvrrzcyq0pnccw98q5-pcsx2-2.6.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/cgdhnwmvpx9i954jg72hmm3ip09hj1bg-pcsx2-2.6.3
       Last 25 log lines:
       >       |                                                      ~~~~~~  ^
       > /build/source/pcsx2/GS/GSCapture.cpp:689:42: error: no member named 'sample_fmts' in 'AVCodec'
       >   689 |                 for (const AVSampleFormat* p = acodec->sample_fmts; *p != AV_SAMPLE_FMT_NONE; p++)
       >       |                                                ~~~~~~  ^
       > /build/source/pcsx2/GS/GSCapture.cpp:700:48: error: no member named 'sample_fmts' in 'AVCodec'
       >   700 |                         s_audio_codec_context->sample_fmt = acodec->sample_fmts[0];
       >       |                                                             ~~~~~~  ^
       > [ 67%] Building CXX object pcsx2/CMakeFiles/PCSX2.dir/GS/GSVector.cpp.o
       > /build/source/pcsx2/GS/GSCapture.cpp:1536:15: error: no member named 'pix_fmts' in 'AVCodec'
       >  1536 |         if (v_codec->pix_fmts == nullptr)
       >       |             ~~~~~~~  ^
       > /build/source/pcsx2/GS/GSCapture.cpp:1542:27: error: no member named 'pix_fmts' in 'AVCodec'
       >  1542 |         for (int i = 0; v_codec->pix_fmts[i] != AVPixelFormat::AV_PIX_FMT_NONE; i++)
       >       |                         ~~~~~~~  ^
       > /build/source/pcsx2/GS/GSCapture.cpp:1544:29: error: no member named 'pix_fmts' in 'AVCodec'
       >  1544 |                 ret.emplace_back(v_codec->pix_fmts[i], wrap_av_get_pix_fmt_name(v_codec->pix_fmts[i]));
       >       |                                  ~~~~~~~  ^
       > /build/source/pcsx2/GS/GSCapture.cpp:1544:76: error: no member named 'pix_fmts' in 'AVCodec'
       >  1544 |                 ret.emplace_back(v_codec->pix_fmts[i], wrap_av_get_pix_fmt_name(v_codec->pix_fmts[i]));
       >       |                                                                                 ~~~~~~~  ^
       > 11 errors generated.
       > make[2]: *** [pcsx2/CMakeFiles/PCSX2.dir/build.make:1648: pcsx2/CMakeFiles/PCSX2.dir/GS/GSCapture.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:1334: pcsx2/CMakeFiles/PCSX2.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/169kn96wbzd7aamvrrzcyq0pnccw98q5-pcsx2-2.6.3.drv
error: Cannot build '/nix/store/n3bmnjsbvax4q4hgxy0ynwli4dwhdzmk-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hqlxhsp2n6lwsqrvz60rq6d35k47g1aa-home-manager-path
error: Cannot build '/nix/store/g188b78kay3vbhhjxxmcnikk9mzbazra-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/drw3f9i1f3yrr3yddf58kmfv4jvrn7vk-man-paths
error: Cannot build '/nix/store/4dqjd4cgj744i2zj43ylqx65rsnrvn1a-pcsx2-2.6.3-fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x6kfdbz65cbnxcv67k42ib9xm0p4j20r-pcsx2-2.6.3-fish-completions
error: Cannot build '/nix/store/ya6blys5q3201ish9d7ygq2gy15k7ljx-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wxhsqzfp4qh3w3ra21chpsqwnlfc23rp-home-manager-generation
error: Cannot build '/nix/store/79nga8m79maidsrpv4vhz6r36i8hiwz0-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l7gisyzjhf4f3lna7w0h8ri9wxc2hx3k-user-environment
error: Cannot build '/nix/store/wr2j347yr4cgld61apvwqbhwdmh9z7lg-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7y74rjzm97jfmqj0cbl90bhcg1blfjnj-etc
error: Cannot build '/nix/store/gj8nib25zg9j7487lxibmjwz5r2mjcc1-nixos-system-desktop-26.11.20260813.0e251e2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ld6vgdad2i2hhys8i5jrrkrf1y03rdaj-nixos-system-desktop-26.11.20260813.0e251e2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6-cachyos, NixOS, 26.11 (Zokor), 26.11.20260809.279b4a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fdg9rqpsa2dkcap3m4zmxbrqyk9rn0pq-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552417
