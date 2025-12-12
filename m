From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Fri, 12 Dec 2025 10:19:34 +0000
Message-ID: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When building a NixOS generation (tested with this channel version: nixos-25.11.1335.09eb77e94fa2) that includes the package `linphonePackages.linphone-desktop`, the build eventually fails with this error message at the bottom of the log:
```
Resolving deltas: 100% (158808/158808), done.
error: Cannot build '/nix/store/ry8ls6z8igc83nwgp7372sglxm6xz8bp-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source
error: Cannot build '/nix/store/bpxw56xvgx0rv1lzvs4fiii5blav2j36-bctoolbox-5.4.67.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bh80kzpj7668fbhcz7g376h9bmg17k3n-bctoolbox-5.4.67
error: Cannot build '/nix/store/rbiw08plxd9c2kar2p9w6qv8j956fmpw-belcard-5.4.67.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xiw6bv7wzfr4c1njjh6z7np0iqqwbj17-belcard-5.4.67
error: Cannot build '/nix/store/5c7hnd7fz4yyrjlc5ird1a8dwyk0y40n-linphone-desktop-5.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iywb8hk3mm0c0nrpaqm24qc6nhryq409-linphone-desktop-5.3.2
error: Cannot build '/nix/store/4grrwkv6l69fp32xr3bvy5q3aqzj2h9b-linphone-desktop-5.3.2_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0l5afbv95f4haya6gr6wpcyhy6naafhh-linphone-desktop-5.3.2_fish-completions
error: Cannot build '/nix/store/llkbz25sawdzaaf7rjffcivghjb14lll-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qbagby1z79mld9qff3s63hpl76z9a04g-man-paths
error: Cannot build '/nix/store/fpcsdjdviqgx1m54lnn3mbw5j3j424p3-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n4v17v16a8j0msfqjz61n516fnx5bzyh-system-path
error: Cannot build '/nix/store/ilpdbhy1yf58fyncfqjg1lkpqdcqwkn4-nixos-system-xaver-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/czq79zxjwpsnz1g0n9sgqsmwv6nl5q7k-nixos-system-xaver-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
In between the long log, there are numerous messages like this:
```
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/mbedtls'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/mbedtls.git/': Failed to connect to gitlab.linphone.org port 443 after 19516 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/external/mbedtls.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/mbedtls' failed
Failed to clone 'external/mbedtls'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/libvpx'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/libvpx.git/': Failed to connect to gitlab.linphone.org port 443 after 19517 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/external/libvpx.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/libvpx' failed
Failed to clone 'external/libvpx'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/belle-sip'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/belle-sip.git/': Failed to connect to gitlab.linphone.org port 443 after 45 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/belle-sip.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/belle-sip' failed
Failed to clone 'belle-sip'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/dav1d'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/dav1d.git/': Failed to connect to gitlab.linphone.org port 443 after 44 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/external/dav1d.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/dav1d' failed
```
### Steps to reproduce

1. Include `linphonePackages.linphone-desktop` in the packages set.
2. Run `sudo nixos-rebuild switch`

### Expected behaviour

I would expect for that NixOS generation to build and Linphone to be installed and working.

### Screenshots

_No response_

### Relevant log output
```console
$ sudo nixos-rebuild switch
(...)
From https://gitlab.linphone.org/BC/public/linphone-sdk
 * tag               5.4.67     -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'bcg729' (https://gitlab.linphone.org/BC/public/bcg729.git) registered for path 'bcg729'
Submodule 'bcmatroska2' (https://gitlab.linphone.org/BC/public/bcmatroska2.git) registered for path 'bcmatroska2'
Submodule 'bctoolbox' (https://gitlab.linphone.org/BC/public/bctoolbox.git) registered for path 'bctoolbox'
Submodule 'bcunit' (https://gitlab.linphone.org/BC/public/bcunit.git) registered for path 'bcunit'
Submodule 'belcard' (https://gitlab.linphone.org/BC/public/belcard.git) registered for path 'belcard'
Submodule 'belle-sip' (https://gitlab.linphone.org/BC/public/belle-sip.git) registered for path 'belle-sip'
Submodule 'belr' (https://gitlab.linphone.org/BC/public/belr.git) registered for path 'belr'
Submodule 'bzrtp' (https://gitlab.linphone.org/BC/public/bzrtp.git) registered for path 'bzrtp'
Submodule 'external/aom' (https://gitlab.linphone.org/BC/public/external/aom.git) registered for path 'external/aom'
Submodule 'external/bv16-floatingpoint' (https://gitlab.linphone.org/BC/public/external/bv16-floatingpoint.git) registered for path 'external/bv16-floatingpoint'
Submodule 'external/codec2' (https://gitlab.linphone.org/BC/public/external/codec2.git) registered for path 'external/codec2'
Submodule 'external/dav1d' (https://gitlab.linphone.org/BC/public/external/dav1d.git) registered for path 'external/dav1d'
Submodule 'external/decaf' (https://gitlab.linphone.org/BC/public/external/decaf.git) registered for path 'external/decaf'
Submodule 'external/ffmpeg' (https://gitlab.linphone.org/BC/public/external/ffmpeg.git) registered for path 'external/ffmpeg'
Submodule 'external/gsm' (https://gitlab.linphone.org/BC/public/external/gsm.git) registered for path 'external/gsm'
Submodule 'external/jsoncpp' (https://gitlab.linphone.org/BC/public/external/jsoncpp.git) registered for path 'external/jsoncpp'
Submodule 'external/libjpeg-turbo' (https://gitlab.linphone.org/BC/public/external/libjpeg-turbo.git) registered for path 'external/libjpeg-turbo'
Submodule 'external/liboqs' (https://gitlab.linphone.org/BC/public/external/liboqs.git) registered for path 'external/liboqs'
Submodule 'external/libvpx' (https://gitlab.linphone.org/BC/public/external/libvpx.git) registered for path 'external/libvpx'
Submodule 'external/libxml2' (https://gitlab.linphone.org/BC/public/external/libxml2.git) registered for path 'external/libxml2'
Submodule 'external/libyuv' (https://gitlab.linphone.org/BC/public/external/libyuv.git) registered for path 'external/libyuv'
Submodule 'external/mbedtls' (https://gitlab.linphone.org/BC/public/external/mbedtls.git) registered for path 'external/mbedtls'
Submodule 'external/opencore-amr' (https://gitlab.linphone.org/BC/public/external/opencore-amr.git) registered for path 'external/opencore-amr'
Submodule 'external/openh264' (https://gitlab.linphone.org/BC/public/external/openh264.git) registered for path 'external/openh264'
Submodule 'external/openldap' (https://gitlab.linphone.org/BC/public/external/openldap.git) registered for path 'external/openldap'
Submodule 'external/opus' (https://gitlab.linphone.org/BC/public/external/opus.git) registered for path 'external/opus'
Submodule 'external/soci' (https://gitlab.linphone.org/BC/public/external/soci.git) registered for path 'external/soci'
Submodule 'external/speex' (https://gitlab.linphone.org/BC/public/external/speex.git) registered for path 'external/speex'
Submodule 'external/sqlite3' (https://gitlab.linphone.org/BC/public/external/sqlite3.git) registered for path 'external/sqlite3'
Submodule 'external/srtp' (https://gitlab.linphone.org/BC/public/external/srtp.git) registered for path 'external/srtp'
Submodule 'external/vo-amrwbenc' (https://gitlab.linphone.org/BC/public/external/vo-amrwbenc.git) registered for path 'external/vo-amrwbenc'
Submodule 'external/xerces-c' (https://gitlab.linphone.org/BC/public/external/xerces-c.git) registered for path 'external/xerces-c'
Submodule 'external/zlib' (https://gitlab.linphone.org/BC/public/external/zlib.git) registered for path 'external/zlib'
Submodule 'external/zxing-cpp' (https://gitlab.linphone.org/BC/public/external/zxing-cpp.git) registered for path 'external/zxing-cpp'
Submodule 'liblinphone' (https://gitlab.linphone.org/BC/public/liblinphone.git) registered for path 'liblinphone'
Submodule 'lime' (https://gitlab.linphone.org/BC/public/lime.git) registered for path 'lime'
Submodule 'mediastreamer2' (https://gitlab.linphone.org/BC/public/mediastreamer2.git) registered for path 'mediastreamer2'
Submodule 'msaaudio' (https://gitlab.linphone.org/BC/public/msaaudio.git) registered for path 'msaaudio'
Submodule 'msamr' (https://gitlab.linphone.org/BC/public/msamr.git) registered for path 'msamr'
Submodule 'msandroidcamera2' (https://gitlab.linphone.org/BC/public/msandroidcamera2.git) registered for path 'msandroidcamera2'
Submodule 'mscodec2' (https://gitlab.linphone.org/BC/public/mscodec2.git) registered for path 'mscodec2'
Submodule 'msoboe' (https://gitlab.linphone.org/BC/public/msoboe.git) registered for path 'msoboe'
Submodule 'msopenh264' (https://gitlab.linphone.org/BC/public/msopenh264.git) registered for path 'msopenh264'
Submodule 'mssilk' (https://gitlab.linphone.org/BC/public/mssilk.git) registered for path 'mssilk'
Submodule 'mswasapi' (https://gitlab.linphone.org/BC/public/mswasapi.git) registered for path 'mswasapi'
Submodule 'mswebrtc' (https://gitlab.linphone.org/BC/public/mswebrtc.git) registered for path 'mswebrtc'
Submodule 'ortp' (https://gitlab.linphone.org/BC/public/ortp.git) registered for path 'ortp'
Submodule 'postquantumcryptoengine' (https://gitlab.linphone.org/BC/public/postquantumcryptoengine.git) registered for path 'postquantumcryptoengine'
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/bcg729'...
remote: Enumerating objects: 126, done.
remote: Counting objects: 100% (126/126), done.
remote: Compressing objects: 100% (80/80), done.
remote: Total 126 (delta 58), reused 86 (delta 41), pack-reused 0
Receiving objects: 100% (126/126), 162.84 KiB | 2.76 MiB/s, done.
Resolving deltas: 100% (58/58), done.
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/belle-sip'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/belle-sip.git/': Failed to connect to gitlab.linphone.org port 443 after 45 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/belle-sip.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/belle-sip' failed
Failed to clone 'belle-sip'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/belr'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/belr.git/': Failed to connect to gitlab.linphone.org port 443 after 46 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/belr.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/belr' failed
Failed to clone 'belr'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/codec2'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/codec2.git/': Failed to connect to gitlab.linphone.org port 443 after 48 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/external/codec2.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/codec2' failed
Failed to clone 'external/codec2'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/aom'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/aom.git/': Failed to connect to gitlab.linphone.org port 443 after 48 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/external/aom.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/aom' failed
Failed to clone 'external/aom'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/bzrtp'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/bzrtp.git/': Failed to connect to gitlab.linphone.org port 443 after 49 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/bzrtp.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/bzrtp' failed
Failed to clone 'bzrtp'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/gsm'...
fatal: unable to access 'https://gitlab.linphone.org/BC/public/external/gsm.git/': Failed to connect to gitlab.linphone.org port 443 after 49 ms: Could not connect to server
fatal: clone of 'https://gitlab.linphone.org/BC/public/external/gsm.git' into submodule path '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/external/gsm' failed
Failed to clone 'external/gsm'. Retry scheduled
Cloning into '/nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source/bcmatroska2'...
remote: Enumerating objects: 654, done.
(...)
error: Cannot build '/nix/store/ry8ls6z8igc83nwgp7372sglxm6xz8bp-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/an7rnrk3wrnbci74cpr84c0h76fwsbdq-source
error: Cannot build '/nix/store/bpxw56xvgx0rv1lzvs4fiii5blav2j36-bctoolbox-5.4.67.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bh80kzpj7668fbhcz7g376h9bmg17k3n-bctoolbox-5.4.67
error: Cannot build '/nix/store/rbiw08plxd9c2kar2p9w6qv8j956fmpw-belcard-5.4.67.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xiw6bv7wzfr4c1njjh6z7np0iqqwbj17-belcard-5.4.67
error: Cannot build '/nix/store/5c7hnd7fz4yyrjlc5ird1a8dwyk0y40n-linphone-desktop-5.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iywb8hk3mm0c0nrpaqm24qc6nhryq409-linphone-desktop-5.3.2
error: Cannot build '/nix/store/4grrwkv6l69fp32xr3bvy5q3aqzj2h9b-linphone-desktop-5.3.2_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0l5afbv95f4haya6gr6wpcyhy6naafhh-linphone-desktop-5.3.2_fish-completions
error: Cannot build '/nix/store/llkbz25sawdzaaf7rjffcivghjb14lll-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qbagby1z79mld9qff3s63hpl76z9a04g-man-paths
error: Cannot build '/nix/store/fpcsdjdviqgx1m54lnn3mbw5j3j424p3-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n4v17v16a8j0msfqjz61n516fnx5bzyh-system-path
error: Cannot build '/nix/store/ilpdbhy1yf58fyncfqjg1lkpqdcqwkn4-nixos-system-xaver-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/czq79zxjwpsnz1g0n9sgqsmwv6nl5q7k-nixos-system-xaver-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1056.d9bc5c7dceb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/km3b7rcb61pgkvx8c3jjkssn4rj6sarn-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470112
