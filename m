From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tzdata: fails to build on or after 2026-11-01
Date: Mon, 02 Nov 2026 01:22:41 +0000
Message-ID: <582038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582038
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

tzdata fails to build on or after 2026-11-01. This is because its `now.ck` check hasn't been updated with the recent DST changes to `America/Vancouver`, `America/Edmonton`, and `America/Winnipeg`, which have taken effect today.

### Steps to reproduce

run any system rebuild using `tzdata` without using `cache.nixos.org`

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      # cache.nixos.org's tzdata was built before 2026-11-01, so we gotta force a rebuild
      packages.x86_64-linux.default = pkgs.tzdata.overrideAttrs { forceRebuild = 1; };
    };
}
```
### Expected behaviour

tzdata should build

### Screenshots

_No response_

### Relevant log output
```console
tzdata> make[1]: Leaving directory '/build'
tzdata> rm -fr tzs2050.dir
tzdata> mv to2050new.tzs.out to2050new.tzs
tzdata> if test -s to2050.tzs; then \
tzdata>           if diff -u -F'^TZ=' - - <>/dev/null >&0 2>&1; then  DIFF_TZS='diff -u -F^TZ=';  else  DIFF_TZS='diff -u';  fi && $DIFF_TZS to2050.tzs to2050new.tzs; \
tzdata>         else \
tzdata>           cp to2050new.tzs to2050.tzs; \
tzdata>         fi
tzdata> touch tzs.ck
tzdata> zones America/Phoenix and America/Vancouver identical from now on
tzdata> zones America/Mexico_City and America/Edmonton identical from now on
tzdata> zones America/Jamaica and America/Winnipeg identical from now on
tzdata> make: *** [Makefile:1006: now.ck] Error 1
```
### Additional context

This appears to be an upstream bug. https://lists.iana.org/hyperkitty/list/tz@iana.org/thread/CBEK3HXYBOXGD34ZFDSF64QIDT7ZWGBB/

This also means that tzdata fundamentally doesn't have deterministic tests, which is fun. We can help increase the determinism by doing something like `checkFlags = [ "CHECK_NOW_TIMESTAMP=$$SOURCE_DATE_EPOCH" ];` (thanks Claude Opus 5.5)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.13050.08d3a97586f6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/krkqk1hzlrslzgwmb5glynra6dfc6i9p-nixos-26.05/nixos`

### Notify maintainers

@ajs124 @fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582038
