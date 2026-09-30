From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zapret: hourly restart via RuntimeMaxSec counts as a unit failure
Date: Wed, 30 Sep 2026 07:36:09 +0000
Message-ID: <568518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568518
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`services.zapret` restarts nfqws every hour with `RuntimeMaxSec = "1h"` and `Restart = "always"` ([zapret.nix#L158-L163](https://github.com/NixOS/nixpkgs/blob/d9ebdedde9bdd1dab80e88cc05fbdafa3f50645a/nixos/modules/services/networking/zapret.nix#L158-L163)). The comment there says why: nfqws "loves to crash silently or cause network slowdowns", and restarting it at least hourly gave the best experience.

The catch is that systemd counts each of these restarts as a failure. When `RuntimeMaxSec` is reached, the service is stopped with result `timeout`, so every hour:

- the journal logs `Failed with result 'timeout'`, which reads like a crash;
- `OnFailure=` dependencies are triggered, so a failure notifier has to leave zapret out;
- anything that counts unit failures sees one per hour (17–21 a day on my machine).

Would you be open to changing how the restart is done? Two questions:

1. Is the hourly restart still needed with zapret 72.x? It dates from the module's init in #347805.
2. If it is, would a timer that runs `systemctl try-restart zapret.service` every hour work for you instead? The restart stays, but it ends with result `success`, so it doesn't count as a failure or trigger `OnFailure=`. The interval could also become an option.

I'm happy to open a PR for whichever you prefer.

### Steps to reproduce

1. Enable `services.zapret`.
2. After an hour, `journalctl -u zapret.service` shows `Service reached runtime time limit. Stopping.` and `Failed with result 'timeout'`.
3. To see the `OnFailure=` effect without waiting, a throwaway unit with the same settings is enough: `systemd-run --user --unit=rtm-probe -p RuntimeMaxSec=2s -p Restart=always -p OnFailure=missing.service sleep infinity`. Every restart logs `Triggering OnFailure= dependencies.` A restart with `systemctl --user try-restart rtm-probe` does not.

### Expected behaviour

A planned periodic restart doesn't show up as a unit failure and doesn't trigger `OnFailure=`.

### Screenshots

_No response_

### Relevant log output

```console
$ journalctl -u zapret.service -o cat   # one hourly restart; nfqws startup output cut
zapret.service: Service reached runtime time limit. Stopping.
zapret.service: Failed with result 'timeout'.
zapret.service: Scheduled restart job, restart counter is at 2.
Started DPI bypass service.

$ journalctl --user -o cat   # the throwaway unit from step 3
rtm-probe.service: Service reached runtime time limit. Stopping.
rtm-probe.service: Failed with result 'timeout'.
rtm-probe.service: Triggering OnFailure= dependencies.
rtm-probe.service: Failed to enqueue OnFailure=missing.service job, ignoring: Unit missing.service not found.
rtm-probe.service: Scheduled restart job, restart counter is at 1.
```

### Additional context

- systemd 261.2, zapret 72.13.
- The zapret2 module (#512297) runs upstream's `nfqws2@.service` without a periodic restart.

Disclosure: investigated and drafted with help from Claude Code (Claude Opus 5.5).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20260926.e158d9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/44zyg8i46md22kjs7hr3bdvia86rpd8p-source`

### Notify maintainers

@Nishimara

cc @voronind-com, who added the hourly restart in #347805


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568518
