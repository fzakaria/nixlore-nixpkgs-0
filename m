From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Fri, 19 Jun 2026 21:04:08 +0000
Message-ID: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in #483085, enabling audit and apparmor at the same time caused some issues.

I originally thought this was a systemd ordering issue, but it turned out to be about LSM module ordering instead. From what I can tell, if AppArmor isn't loaded before the BPF LSM module, things break badly. This came up while working on nix-mineral.

After some investigation I came across https://gitlab.com/apparmor/apparmor/-/work_items/199, which pointed to LSM ordering being the actual cause rather than systemd ordering.

I then did some further research and found that BPF handles things in an unusual way, based on these references.
- https://patchwork.kernel.org/project/linux-security-module/patch/20210722004758.12371-23-casey@schaufler-ca.com/
- https://lkml.kernel.org/lkml/d753115f-6cbd-0886-473c-b10485cb7c52@schaufler-ca.com/

This PR also clears up the errors that would get spammed repeatedly when apparmor and audit were both enabled ("audit: error in audit_log_subj_ctx"). My guess is that apparmor loading after BPF caused certain messages (and ACKS that the audit subsystem requires) to not get forwarded correctly because of LSM stacking behaviors.

Worth noting that this isn't unique to nixpkgs. Manjaro users hit the same problem after moving to kernel 6.18, as described in this [thread](https://forum.manjaro.org/t/kernel-6-18-audit-framework/185988/11). That lines up with what we're seeing here. It looks like this only started showing up from 6.18 onward, which is probably why it's becoming more visible in NixOS now that 6.18 is the default kernel for 26.05.

The fact that audit behaves this way, and that apparmor seems fine when audit is disabled is beyond me at the moment.

A few open questions for discussion.

- How should we integrate testing for this? Not sure if it belongs in the apparmor testing module or the audit one. Either way it should be fairly simple to add.
- Given that this may really be a BPF issue to begin with, an alternative approach could be to load BPF last instead, something like:
```nix
security.lsm = lib.mkMerge [ 
    ["landlock" "yama"] 
    (lib.mkAfter ["bpf"]) 
];
```
This would also leave room for other security modules that might run into similar issues, such as SELinux down the line, to be loaded before BPF as well.

Made with love and without AI.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533428
base-commit: 2ca2b09ef294aae2f3935a568b9a228bfd5ac05f
