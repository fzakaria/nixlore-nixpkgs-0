From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wf-recorder
Date: Sun, 16 Aug 2026 07:35:45 +0000
Message-ID: <553244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553244
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. add `environment.systemPackages = [ pkgs.wf-recorder ];` to your flake

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/d8q1nh76bbp9c11b0yynqbiya2q2grry-wf-recorder-0.6.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5wmpmmxmsssl7vjklc1vpd5k7pd71w4g-wf-recorder-0.6.0
       Last 25 log lines:
       >       |                    ^~~~~~~~~~~
       > ../src/frame-writer.cpp:557:44: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
       >   557 |         if (av_get_bytes_per_sample(codec->sample_fmts[i]) >= 2)
       >       |                                            ^~~~~~~~~~~
       > ../src/frame-writer.cpp:558:27: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
       >   558 |             return codec->sample_fmts[i];
       >       |                           ^~~~~~~~~~~
       > ../src/frame-writer.cpp:561:19: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
       >   561 |     return codec->sample_fmts[0];
       >       |                   ^~~~~~~~~~~
       > ../src/frame-writer.cpp: In function 'bool check_fmt_available(const AVCodec*, AVSampleFormat)':
       > ../src/frame-writer.cpp:565:59: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
       >   565 |     for (const enum AVSampleFormat *sample_ptr = codec -> sample_fmts; *sample_ptr != -1; sample_ptr++)
       >       |                                                           ^~~~~~~~~~~
       > ../src/frame-writer.cpp: In function 'AVSampleFormat convert_codec_sample_fmt(const AVCodec*, std::string)':
       > ../src/frame-writer.cpp:582:24: error: 'const AVCodec' {aka 'const struct AVCodec'} has no member named 'sample_fmts'
       >   582 |     } else if (!codec->sample_fmts || check_fmt_available(codec, converted_fmt))
       >       |                        ^~~~~~~~~~~
       > ../src/frame-writer.cpp:591:1: warning: control reaches end of non-void function [-Wreturn-type]
       >   591 | }
       >       | ^
       > [17/20] Compiling C++ object wf-recorder.p/src_pulse.cpp.o
       > [18/20] Compiling C++ object wf-recorder.p/src_pipewire.cpp.o
       > [19/20] Compiling C++ object wf-recorder.p/src_main.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/d8q1nh76bbp9c11b0yynqbiya2q2grry-wf-recorder-0.6.0.drv
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260813.0e251e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/553244
