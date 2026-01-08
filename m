From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davis: fails to launch on x86_64-linux
Date: Thu, 08 Jan 2026 10:08:34 +0000
Message-ID: <478020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478020
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I've installed davis with the davis module using `services.davis.enable = true`. The `davis-db-migrate.service `systemd unit fails to launch, but the real error is that the davis PHP code is unable to locate the Symphony Framework installation.

Starting `davis-db-migrate.service` gives this:

```console
Jan 08 15:36:30 endeavour systemd[1]: Starting Migrate davis database...
Jan 08 15:36:30 endeavour davis-db-migrate-start[467472]: Fatal error: Uncaught LogicException: Symfony Runtime is missing. Try running "composer require symfony/runtime". in /nix/store/p>
Jan 08 15:36:30 endeavour davis-db-migrate-start[467472]: Stack trace:
Jan 08 15:36:30 endeavour davis-db-migrate-start[467472]: #0 {main}
Jan 08 15:36:30 endeavour davis-db-migrate-start[467472]:   thrown in /nix/store/p9flx46m67wmdgvyn4rqs10sjwk0dng5-davis-5.3.0/bin/console on line 21
Jan 08 15:36:30 endeavour systemd[1]: davis-db-migrate.service: Main process exited, code=exited, status=255/EXCEPTION
Jan 08 15:36:30 endeavour systemd[1]: davis-db-migrate.service: Failed with result 'exit-code'.
Jan 08 15:36:30 endeavour systemd[1]: Failed to start Migrate davis database.
```

Running console directly from the davis package also gives the same error.

### Steps to reproduce

Install davis and try to run console.

### Expected behaviour

davis is supposed to run

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/p9flx46m67wmdgvyn4rqs10sjwk0dng5-davis-5.3.0/bin/console

Fatal error: Uncaught LogicException: Symfony Runtime is missing. Try running "composer require symfony/runtime". in /nix/store/p9flx46m67wmdgvyn4rqs10sjwk0dng5-davis-5.3.0/bin/console:21
Stack trace:
#0 {main}
  thrown in /nix/store/p9flx46m67wmdgvyn4rqs10sjwk0dng5-davis-5.3.0/bin/console on line 21
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478020
