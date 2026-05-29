From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nixseparatedebuginfod2: no listen address was specified with --listen-address and systemd socket activation was not used
Date: Fri, 29 May 2026 23:41:24 +0000
Message-ID: <525775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525775
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`nixseperatedebuginfod2` crash loops.

### Steps to reproduce

My nixseparatedebuginfod2 config:

```
{
  config,
  ...
}:

{
  # Provides debug symbols for troubleshooting purposes
  services.nixseparatedebuginfod2 = {
    enable = true;
    substituters = config.nix.settings.substituters;
  };
}
```

### Expected behaviour

It should work.

### Screenshots

_No response_

### Relevant log output

```console
May 29 16:36:56 apple systemd[1]: Starting nixseparatedebuginfod2.service...
░░ Subject: A start job for unit nixseparatedebuginfod2.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit nixseparatedebuginfod2.service has begun execution.
░░ 
░░ The job identifier is 81123.
May 29 16:36:56 apple nixseparatedebuginfod2[798211]: Error: no listen address was specified with --listen-address and systemd socket activation was not used
May 29 16:36:56 apple systemd[1]: nixseparatedebuginfod2.service: Main process exited, code=exited, status=1/FAILURE
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOwOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`


### Notify maintainers

@symphorien @Feyorsh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525775
