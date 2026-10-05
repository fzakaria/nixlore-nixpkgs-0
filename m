From: "lorinder" <lorinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: duckdb, aarch64 on hydra: log limit exceeded
Date: Mon, 05 Oct 2026 22:05:11 +0000
Message-ID: <570642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570642
X-GitHub-Login: lorinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

The aarch64 version of duckdb does not appear to build on hydra, due to a "log limit exceeded" failure.  See

https://hydra.nixos.org/build/347100928

It does build fine on my aarch64 sbc, however.  The log file created is close to 200MB large.  The problem appears to be warnings due to the `-Wsfinae-incomplete` flag.  Using `-Wno-sfinae-incomplete` would presumably substantially reduce the log size, and thus the build on Hydra could work, but I haven't tried this.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347100928

### Relevant log output

```console
...
/build/source/src/include/duckdb/function/compression_function.hpp:37:7: warning: defining 'duckdb::CompressionInfo', which previously failed to be complete in a SFINAE context [-Wsfinae-incomplete=]
   37 | class CompressionInfo {
      |       ^~~~~~~~~~~~~~~
In file included from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/shared_ptr_base.h:57,
                 from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/shared_ptr.h:53,
                 from /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/memory:82,
                 from /build/source/src/include/duckdb/common/constants.hpp:11,
                 from /build/source/src/include/duckdb/common/enums/profiler_format.hpp:11,
                 from /build/source/src/include/duckdb/main/connection.hpp:11,
                 from /build/source/src/include/duckdb.hpp:11:
/nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/refwrap.h:227:12: note: here.  Use '-Wsfinae-incomplete=2' for a diagnostic at that point
  227 |     struct _Reference_wrapper_base
      |            ^~~~~~~~~~~~~~~~~~~~~~~
...
```

### Additional context

As mentioned, but it doesn't hurt to stress it, this appears to only result in Hydra builds to fail; local builds pass, albeit with a huge log file.  Of course, it means that every aarch64 user using duckdb has to build this from scratch, which is expensive.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.8-edge-rockchip64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/niq1sldakbkvkkl2blkwy80rn1gjcph6-nixpkgs/nixpkgs`

### Notify maintainers

@cameronraysmith @costrouc @cpcloud 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570642
