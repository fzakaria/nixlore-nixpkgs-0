From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg-headless when using zenver4 compiler tuning
Date: Fri, 26 Dec 2025 21:02:47 +0000
Message-ID: <474436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474436
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce
```nix
  nix.settings.system-features = [
    "gccarch-znver4"
  ];
  nixpkgs.hostPlatform = {
    # The system will take many hours and run out of space to rebuild with native support
    gcc.arch = "znver4";
    gcc.tune = "znver4";
    system = "x86_64-linux";
  };
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/1050ijjyrba8632kvrb9r5vmbjvi3qis-ffmpeg-headless-8.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0j8j5l0izfvxscbc53y88n1lmfkv9lxl-ffmpeg-headless-8.0-bin
         /nix/store/6wf7hbk7g1b16kr2vcdc157lrdfxvwha-ffmpeg-headless-8.0-lib
         /nix/store/8kc3zmfd154zjki5c8qnj5dksz5vxlz2-ffmpeg-headless-8.0-data
         /nix/store/9d67s0x5kzw49d97mnv5h14c94lfpj0b-ffmpeg-headless-8.0-dev
         /nix/store/bbp5ryqilmh789z174w3wv2xf9apn826-ffmpeg-headless-8.0
         /nix/store/j926cnvp1fbhjgldzz1wr2gj0ps1lq9q-ffmpeg-headless-8.0-doc
         /nix/store/qgbgzsa9ac2kadd0kxn1vaig13i0f268-ffmpeg-headless-8.0-man
       Last 25 log lines:
       > TEST    vsynth1-flashsv2
       > TEST    vsynth1-huffyuv
       > TEST    vsynth1-huffyuvbgr24
       > TEST    vsynth1-huffyuvbgra
       > TEST    vsynth1-jpegls
       > TEST    vsynth1-jpeg2000
       > TEST    vsynth1-jpeg2000-97
       > TEST    vsynth1-jpeg2000-gbrp12
       > TEST    vsynth1-jpeg2000-yuva444p16
       > TEST    vsynth1-magicyuv
       > TEST    vsynth1-mjpeg
       > --- ./tests/ref/vsynth/vsynth1-huffyuvbgra     1970-01-01 00:00:01.000000000 +0000
       > +++ tests/data/fate/vsynth1-huffyuvbgra     2025-12-26 20:40:44.927551964 +0000
       > @@ -1,4 +1,4 @@
       > -98e1f0bd1734cfb0eb0b442259a7de32 *tests/data/fate/vsynth1-huffyuvbgra.avi
       > -14464170 tests/data/fate/vsynth1-huffyuvbgra.avi
       > -49c03ab1b73b7cd3cabc3c77a9479c9e *tests/data/fate/vsynth1-huffyuvbgra.out.rawvideo
       > -stddev:    3.16 PSNR: 38.12 MAXDIFF:   50 bytes:  7603200/  7603200
       > +a671af74c638d93f9e2416ffb7fc1b66 *tests/data/fate/vsynth1-huffyuvbgra.avi
       > +14475070 tests/data/fate/vsynth1-huffyuvbgra.avi
       > +a242b16c132393d73871564a3cfdbdda *tests/data/fate/vsynth1-huffyuvbgra.out.rawvideo
       > +stddev:   58.15 PSNR: 12.84 MAXDIFF:  208 bytes:  7603200/  7603200
       > Test vsynth1-huffyuvbgra failed. Look at tests/data/fate/vsynth1-huffyuvbgra.err for details.
       > make: *** [tests/Makefile:320: fate-vsynth1-huffyuvbgra] Error 1
       > make: *** Waiting for unfinished jobs....
```

### Additional context

[ffmpeg-headless.txt](https://github.com/user-attachments/files/24350909/ffmpeg-headless.txt)

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/sizirny50f893gx0gbivbqyys4fxghnq-source`
```

### Notify maintainers

@Atemu @jopejoe1 @emilazy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474436
