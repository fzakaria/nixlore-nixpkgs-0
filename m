From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wf-recorder
Date: Sat, 22 Aug 2026 04:59:09 +0000
Message-ID: <553244.c5378028025@nixpkgs.nixlore.dev>
In-Reply-To: <553244@nixpkgs.nixlore.dev>
References: <553244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553244#issuecomment-5378028025
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is already fixed on master, and I think it can be closed.

The failure is real, but it was a window rather than a standing break. `wf-recorder` took its ffmpeg
from the unpinned `ffmpeg` attribute, that attribute moved to ffmpeg 9, and ffmpeg 9 removed
`AVCodec.sample_fmts` and `AVCodec.pix_fmts` (deprecated in 7.1). #552231 pinned the package to
`ffmpeg_8` and was merged in `0b4694db4a0737f8802ea4a40e2d9e7fcb13be7b` at 2026-08-13 10:15 UTC.

The report is from a snapshot just short of that. `26.11.20260813.0e251e2` is commit `0e251e2`,
dated 2026-08-13 05:33 UTC, which `GET /compare` puts **74 commits before** the fix.

Checked on current master (`a9f88d607`) rather than assumed, x86_64-linux:

```
$ nix-build -A wf-recorder --check      # forces a real compile instead of a substitution
...
Running phase: fixupPhase
/nix/store/nc6g2rqsy02aznsh0w680b78bjixdl1k-wf-recorder-0.6.0

$ ldd result/bin/wf-recorder | grep -o 'ffmpeg[^/ ]*' | sort -u
ffmpeg-8.1.2-lib

$ result/bin/wf-recorder --help | head -2
Usage: wf-recorder [OPTION]... -f [FILE]...
Screen recording of wlroots-based compositors
```

`--check` also reported no output difference, so it rebuilt from source and landed on the same path.

One thing worth leaving on the record before this closes, since the pin buys time rather than
fixing the cause: wf-recorder 0.6.0 and upstream `master` both still use the removed fields, so this
returns the day `ffmpeg_8` leaves nixpkgs. The upstream report is
[ammen99/wf-recorder#350](https://github.com/ammen99/wf-recorder/issues/350), open since 08-04, with
Arch and Fedora both carrying a downstream patch and nobody having upstreamed it yet. Porting those
call sites to `avcodec_get_supported_config()` upstream is what actually retires the pin.
