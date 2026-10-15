From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: cannot set automation (caused by missing PYTHONPATH)
Date: Thu, 15 Oct 2026 13:55:09 +0000
Message-ID: <574466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574466
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Trying to set an automation in Open WebUI fails complaining about an invalid RRULE without specific error message (`{"error": "Invalid schedule: Invalid RRULE: "}`). This happens both when doing it manually using the UI or when a model decides to use the respective tool (`create_automation`) in a chat.

### Steps to reproduce

Set up and configure Open WebUI (e.g. `services.open-webui.enable = true` and configuration using the GUI) until it is in an at least minimally working state. Go to Automations -> Create, try to create an automation. OR: ask your configured LLM to set up a recurring task and have it not use the calendar.

### Minimal reproducer

```nix

```

### Expected behaviour

The automation should be created without error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Doing some detective work, the culprit seems to be that processing of the `RRULE` is handled by a subprocess. That subprocess does not inherit the dependencies configured via `site.addsitedir` in the wrapper and therefore fails. (And it's arguably a bug in open-webui that no actionable error is output.)

Indeed, setting up the `PYTHONPATH` fixes the issue for me, as the environment variable is inheirted by the subprocess. I've just set `services.open-webui.environment.PYTHONPATH` to the path configured by `site.addsitedir` in the wrapper to verify this, but a proper solution should probably target the open-webui package, making the wrapper set `PYTHONPATH`. A similar issue in `textext` #384042 was fixed exactly that way in #544320. I was tempted to file a PR with that diff adapted to open-webui, but as I know close to nothing about python packaging in nix, I decided rather not to. (If this problem affects even more packages, an option in `buildPythonApplication` might be desirable.)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.05 (Yarara), 26.05.20261013.a033e66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/mcw86k11xl4bnd6mhb7b93l34kxr13lz-source`


### Notify maintainers

@shivaraj-bh @codgician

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574466
