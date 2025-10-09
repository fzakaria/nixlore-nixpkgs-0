From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg-full 7.1, as configured by handbrake
Date: Thu, 09 Oct 2025 15:16:16 +0000
Message-ID: <450339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450339
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```console
nix build github:nixos/nixpkgs/nixos-unstable#handbrake
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308821844

### Relevant log output

```console
libavfilter/vf_lcevc.c: In function 'send_frame':
libavfilter/vf_lcevc.c:142:78: warning: passing argument 4 of 'LCEVC_SendDecoderEnhancementData' makes integer from pointer without a cast [-Wint-conversion]
  142 |         res = LCEVC_SendDecoderEnhancementData(lcevc->decoder, in->pts, 0, sd->data, sd->size);
      |                                                                            ~~^~~~~~
      |                                                                              |
      |                                                                              uint8_t * {aka unsigned char *}
In file included from libavfilter/vf_lcevc.c:23:
/nix/store/nimmvszcyrsljvg2km72xprpydxwabn6-lcevcdec-4.0.1-dev/include/LCEVC/lcevc_dec.h:757:61: note: expected 'uint32_t' {aka 'unsigned int'} but argument is of type 'uint8_t *' {aka 'unsigned char *'}
  757 |                                                    uint32_t byteSize );
      |                                                    ~~~~~~~~~^~~~~~~~
libavfilter/vf_lcevc.c:142:15: error: too many arguments to function 'LCEVC_SendDecoderEnhancementData'
  142 |         res = LCEVC_SendDecoderEnhancementData(lcevc->decoder, in->pts, 0, sd->data, sd->size);
      |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/nimmvszcyrsljvg2km72xprpydxwabn6-lcevcdec-4.0.1-dev/include/LCEVC/lcevc_dec.h:754:18: note: declared here
  754 | LCEVC_ReturnCode LCEVC_SendDecoderEnhancementData( LCEVC_DecoderHandle decHandle,
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
libavfilter/vf_lcevc.c:151:58: error: incompatible type for argument 3 of 'LCEVC_SendDecoderBase'
  151 |     res = LCEVC_SendDecoderBase(lcevc->decoder, in->pts, 0, picture, -1, in);
      |                                                          ^
      |                                                          |
      |                                                          int
/nix/store/nimmvszcyrsljvg2km72xprpydxwabn6-lcevcdec-4.0.1-dev/include/LCEVC/lcevc_dec.h:779:61: note: expected 'LCEVC_PictureHandle' but argument is of type 'int'
  779 |                                         LCEVC_PictureHandle base,
      |                                         ~~~~~~~~~~~~~~~~~~~~^~~~
libavfilter/vf_lcevc.c:151:61: error: incompatible type for argument 4 of 'LCEVC_SendDecoderBase'
  151 |     res = LCEVC_SendDecoderBase(lcevc->decoder, in->pts, 0, picture, -1, in);
      |                                                             ^~~~~~~
      |                                                             |
      |                                                             LCEVC_PictureHandle
/nix/store/nimmvszcyrsljvg2km72xprpydxwabn6-lcevcdec-4.0.1-dev/include/LCEVC/lcevc_dec.h:780:50: note: expected 'uint32_t' {aka 'unsigned int'} but argument is of type 'LCEVC_PictureHandle'
  780 |                                         uint32_t timeoutUs,
      |                                         ~~~~~~~~~^~~~~~~~~
libavfilter/vf_lcevc.c:151:70: warning: passing argument 5 of 'LCEVC_SendDecoderBase' makes pointer from integer without a cast [-Wint-conversion]
  151 |     res = LCEVC_SendDecoderBase(lcevc->decoder, in->pts, 0, picture, -1, in);
      |                                                                      ^~
      |                                                                      |
      |                                                                      int
/nix/store/nimmvszcyrsljvg2km72xprpydxwabn6-lcevcdec-4.0.1-dev/include/LCEVC/lcevc_dec.h:781:47: note: expected 'void *' but argument is of type 'int'
  781 |                                         void* userData );
      |                                         ~~~~~~^~~~~~~~
libavfilter/vf_lcevc.c:151:11: error: too many arguments to function 'LCEVC_SendDecoderBase'
  151 |     res = LCEVC_SendDecoderBase(lcevc->decoder, in->pts, 0, picture, -1, in);
      |           ^~~~~~~~~~~~~~~~~~~~~
/nix/store/nimmvszcyrsljvg2km72xprpydxwabn6-lcevcdec-4.0.1-dev/include/LCEVC/lcevc_dec.h:777:18: note: declared here
  777 | LCEVC_ReturnCode LCEVC_SendDecoderBase( LCEVC_DecoderHandle decHandle,
      |                  ^~~~~~~~~~~~~~~~~~~~~
```

### Additional context

I assume that this was caused by 8ce92ef095913dd1ed37f8235cdd30a279e6a468. Maybe [this patch](https://github.com/NixOS/nixpkgs/blob/8ce92ef095913dd1ed37f8235cdd30a279e6a468/pkgs/development/libraries/ffmpeg/generic.nix#L517) needs to be applied to version 7.1 (the one Handbrake is building here) as well?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20251006.20c4598`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/d7s7pkgp0shkac0qwf2f9w956fi6rh1i-source`

### Notify maintainers

@Anton-Latukha @wmertens (Handbrake maintainers, since `ffmpeg-full` is building correctly on its own)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450339
