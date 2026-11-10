From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tzdata
Date: Tue, 10 Nov 2026 15:05:03 +0000
Message-ID: <586169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586169
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Check out Nixpkgs at f940084def73 or 4fe25e12eb9f (at time of writing, these are the tips of the "master" and "nixpkgs-unstable" branches respectively)
2. `nix-build -A tzdata`: assuming you're set up to use the regular Nixpkgs cache, this should succeed, downloading from the cache if required.
3. `nix-build -A tzdata --check`: this fails.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352551500

### Relevant log output

```console
rm -fr now.ckd
mkdir now.ckd
./zic -d now.ckd tzdata.zi
now=$(./date +%s) && \
          future=$((28 * 366 * 24 * 60 * 60 + $now)) && \
          ./zdump -i -t $now,$future \
             $(find "$PWD/now.ckd"/????*/ -type f) \
             >now.ckd/zdump-now.tab && \
          ./zdump -i -t 0,$future \
             $(find "$PWD/now.ckd" -name Etc -prune -o -type f ! -name '*.tab' -print) \
             >now.ckd/zdump-1970.tab && \
        awk \
          -v now=$now \
          -v now_out=now.ck.out \
          -v zdump_table=now.ckd/zdump-now.tab \
          -f checknow.awk zonenow.tab
zones America/Phoenix and America/Vancouver identical from now on
make: *** [Makefile:1005: now.ck] Error 1
```

### Additional context

My best guess is that this test is dependent on the local system clock, so it succeeded on Hydra but now fails in my build environment

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/5g4bbask5q5z4kr3k81s1nd3740mb8a9-source`

### Notify maintainers

@ajs124, @fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/586169
