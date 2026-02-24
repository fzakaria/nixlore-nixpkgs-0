From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: opus-tools
Date: Tue, 24 Feb 2026 14:28:01 +0000
Message-ID: <493680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493680
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
git switch --detach 9be065038f6f
nix-build -A opus-tools
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322161609

### Relevant log output

```console
In file included from src/opusenc.c:71:
src/opusenc.c: In function 'main':
/nix/store/r4zsr444jnsppbia2w847q1g8dc7ihw2-libopusenc-0.2.1-dev/include/opus/opusenc.h:134:63: error: implicit declaration of function '__opus_check_int'; did you mean 'opus_check_int'? [-Wimplicit-function-declaration]
  134 | #define OPE_SET_MUXING_DELAY(x) OPE_SET_MUXING_DELAY_REQUEST, __opus_check_int(x)
      |                                                               ^~~~~~~~~~~~~~~~
src/opusenc.c:866:30: note: in expansion of macro 'OPE_SET_MUXING_DELAY'
  866 |   ret = ope_encoder_ctl(enc, OPE_SET_MUXING_DELAY(max_ogg_delay));
      |                              ^~~~~~~~~~~~~~~~~~~~
/nix/store/r4zsr444jnsppbia2w847q1g8dc7ihw2-libopusenc-0.2.1-dev/include/opus/opusenc.h:134:63: warning: nested extern declaration of '__opus_check_int' [-Wnested-externs]
  134 | #define OPE_SET_MUXING_DELAY(x) OPE_SET_MUXING_DELAY_REQUEST, __opus_check_int(x)
      |                                                               ^~~~~~~~~~~~~~~~
src/opusenc.c:866:30: note: in expansion of macro 'OPE_SET_MUXING_DELAY'
  866 |   ret = ope_encoder_ctl(enc, OPE_SET_MUXING_DELAY(max_ogg_delay));
      |                              ^~~~~~~~~~~~~~~~~~~~
/nix/store/r4zsr444jnsppbia2w847q1g8dc7ihw2-libopusenc-0.2.1-dev/include/opus/opusenc.h:145:59: error: implicit declaration of function '__opus_check_int_ptr'; did you mean 'opus_check_int_ptr'? [-Wimplicit-function-declaration]
  145 | #define OPE_GET_NB_STREAMS(x) OPE_GET_NB_STREAMS_REQUEST, __opus_check_int_ptr(x)
      |                                                           ^~~~~~~~~~~~~~~~~~~~
src/opusenc.c:887:30: note: in expansion of macro 'OPE_GET_NB_STREAMS'
  887 |   ret = ope_encoder_ctl(enc, OPE_GET_NB_STREAMS(&data.nb_streams));
      |                              ^~~~~~~~~~~~~~~~~~
/nix/store/r4zsr444jnsppbia2w847q1g8dc7ihw2-libopusenc-0.2.1-dev/include/opus/opusenc.h:145:59: warning: nested extern declaration of '__opus_check_int_ptr' [-Wnested-externs]
  145 | #define OPE_GET_NB_STREAMS(x) OPE_GET_NB_STREAMS_REQUEST, __opus_check_int_ptr(x)
      |                                                           ^~~~~~~~~~~~~~~~~~~~
src/opusenc.c:887:30: note: in expansion of macro 'OPE_GET_NB_STREAMS'
  887 |   ret = ope_encoder_ctl(enc, OPE_GET_NB_STREAMS(&data.nb_streams));
      |                              ^~~~~~~~~~~~~~~~~~
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493680
