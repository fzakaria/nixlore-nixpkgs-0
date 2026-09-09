From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ayatana-indicator-datetime fails under heavy load
Date: Wed, 09 Sep 2026 21:57:16 +0000
Message-ID: <561741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561741
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Build `ayatana-indicator-datetime` while under heavy load such as when reviewing #559432 with `cores=23` `max-jobs=10` with r5 5900x

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Cannot build '/nix/store/izx3kvy8df12pcgksmxswbv75ksyi4yz-ayatana-indicator-datetime-25.4.0.drv'.
Reason: builder failed with exit code 2.
Output paths:
  /nix/store/5nqny59f9kh7gwhv0j2b3chr81jqj5a0-ayatana-indicator-datetime-25.4.0
Last 20 log lines:
>       Start 26: test-eds-ics-non-attending-alarms
> 26/30 Test #26: test-eds-ics-non-attending-alarms ......................   Passed    8.30 sec
>       Start 27: test-eds-ics-repeating-events-with-individual-change
> 27/30 Test #27: test-eds-ics-repeating-events-with-individual-change ...   Passed    7.82 sec
>       Start 28: test-eds-ics-alarm-custom-sound
> 28/30 Test #28: test-eds-ics-alarm-custom-sound ........................   Passed    7.53 sec
>       Start 29: test-timezone-geoclue
> 29/30 Test #29: test-timezone-geoclue ..................................   Passed    1.56 sec
>       Start 30: test-timezones
> 30/30 Test #30: test-timezones .........................................   Passed    1.70 sec
>
> 93% tests passed, 2 tests failed out of 30
>
> Total Test time (real) = 191.82 sec
>
> The following tests FAILED:
> 	 7 - test-clock (Failed)
> 	16 - test-timezone-timedated (Subprocess aborted)
> Errors while running CTest
> make: *** [Makefile:71: test] Error 8
```

### Additional context

Tried to rebuild before checking the log

this doesn't happen at all on hydra so not urgent.

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`
```

### Notify maintainers

@OPNA2608 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561741
