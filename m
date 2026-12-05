From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/forgejo: cannot enable the dump service without its timer
Date: Sat, 05 Dec 2026 22:12:22 +0000
Message-ID: <598118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598118
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

`services.forgejo.dump.enable` configures both `forgejo-dump.service` and `forgejo-dump.timer`. The module has no option to enable only the service

I run the dump as a required step before a Restic backup. The timer creates one archive on its own schedule. The backup starts the dump again and waits for it to finish. This creates two archives per backup cycle instead of one

### Steps to reproduce

1. On a working Forgejo instance, set `services.forgejo.dump.enable = true;` and `services.forgejo.dump.interval = "02:45";`
2. Schedule a Restic backup for 03:30. Add these dependencies to its service (replace the unit name with the one from your configuration):

   ```nix
   systemd.services.restic-backups-example = {
     requires = [ "forgejo-dump.service" ];
     after = [ "forgejo-dump.service" ];
   };
   ```

3. Let both timers run. The first run leaves the dump service inactive because it is a oneshot without `RemainAfterExit`. The backup starts it again

### Expected behaviour

Keep `forgejo-dump.service` available for manual starts and for other units to require, without a separate timer. For example, `services.forgejo.dump.interval = null;` could omit the timer and preserve the current schedule for existing configurations

### Additional context

`systemd.timers.forgejo-dump.wantedBy = lib.mkForce [ ];` stops automatic activation through `timers.target`, but leaves the timer defined

The module on [master](https://github.com/NixOS/nixpkgs/blob/5a37b2e0c3d69782540671ed50c0f5d4312bd1e4/nixos/modules/services/misc/forgejo.nix#L812-L839) still defines both units under the same condition

I used an LLM-based assistant to draft this report

### System metadata

- System: `x86_64-linux`
- Host OS: `Linux 6.18.65, NixOS 26.11.20261129.113c616 (Zokor)`
- Nix: `2.35.6`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/598118
