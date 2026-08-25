From: "Michael-D-Hart" <Michael-D-Hart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: Power management, thermal throttling, performance degradation
Date: Tue, 25 Aug 2026 00:22:57 +0000
Message-ID: <556260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556260
X-GitHub-Login: Michael-D-Hart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

On AMD Ryzen 9 7945HX with Radeon Graphics / Lenovo Legion Pro 7 16ARX8H the new firmware [20260810](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tag/?h=20260810) causes the following behavior:

**On power saver**:
- When the temperature is ~80+C, the CPU is throttled down to 544MHz.
- The Maximum frequencies (2.5Ghz) and the generic configurations do not change, but the system refuses to go higher once throttled.
- Even if the temperature drops below 80C, the system remains crippled at 544Mhz
- Only when reaching ~70C the system may (or not) decide to stop throttling, if it ever gets the chance to reach it as even light loads seem to push it close to 80C on power saver.
- The performance is greatly degraded (ex: before I could browse the internet with a single firefox tab while writing this comment and maintain about 70C on firmware [20260622](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tag/?h=20260622) , but on [20260810](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tag/?h=20260810) It stays around 80C, crippled at 544Mhz even when the load does not justify it).

When switching from power saver to more aggressive modes (balanced/performance) the temperature spikes when not doing anything (it would have been normal under load). It could be due to a queue of processes that have lined up while the performance has been crippled, or something deeper, but more often than not I notice it reaching maximum temperature and staying there almost indefinitely under light loads that does not justify it (does not happen on the previous version).

Switching back and forth between the two firmware versions, I have confirmed multiple times that I can play games at ~80C on power saving profile, while on the new version with the same profile I play slideshows at 100C. Even browsing the simple HTML sites can make it throttle.

During expensive tasks, such as building the system (compiling, building cuda, etc) I have seen the temperature go over 100C, reaching even 106C which has never happened before.

Logs and configs do not seem to be useful, as the system remains more or less aligned with the previous version for firmware, except the firmware itself which causes those issues. Besides some changes from the kernel and the other packages, nothing in particular to show. Let me know if you need something specific.

This happens regardless of the kernel (6.6, 6.12, 6.18, 7.1). Tested with powerprofilesctl 0.30 and upower 1.91.1 - 1.91.3.

### Steps to reproduce

Keep the CPU temperature over 80C for a while (hard to tell how long but less than a minute) on power saver, and it will throttle to 544mhz and remain there until getting close to 70C

### Expected behaviour

It should behave like the previous firmware where it does not throttle so aggressively and the performance does not degrade so much even with light tasks that do not justify such a high temperature jump.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.05 (Yarara), 26.05.20260822.a9e6d84`        - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/5b2ic4sxjc2lzgxk4hninyw22r5gv5qr-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/556260
