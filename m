From: "c2fc2f" <c2fc2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/open-webui: 'itsdangerous' is missing
Date: Thu, 25 Sep 2025 06:53:58 +0000
Message-ID: <445959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445959
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

open-webui fails to start because the Python dependency itsdangerous is missing from the package closure.

### Steps to reproduce

Enable and start the open-webui service:

```
systemctl enable --now open-webui.service
```

Check logs:

```
journalctl -u open-webui.service -xe
```

### Expected behaviour

The `open-webui` service should start successfully without missing Python modules.

### Screenshots

_No response_

### Relevant log output

```console
ModuleNotFoundError: No module named 'itsdangerous'
open-webui.service: Main process exited, code=exited, status=1/FAILURE
open-webui.service: Failed with result 'exit-code'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.11 (Xantusia), 25.11.20250925.cf13c81`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/a9c1dcb7f00gqfyq5d5p8gvq98ci5rgy-source`

### Notify maintainers

@drupol  @shivaraj-bh 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445959
