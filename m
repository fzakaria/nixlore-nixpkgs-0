From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: edmarketconnector: ModuleNotFoundError: No module named 'requests'
Date: Wed, 21 Oct 2026 16:43:44 +0000
Message-ID: <576917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576917
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

EDMC cannot restart itself after a plugin change and instead throws `ModuleNotFoundError: No module named 'requests'`.

### Steps to reproduce

1. `environment.systemPackages = [ pkgs.edmarketconnector ]`
2. start EDMC on a terminal so you can see the output
3. disable a plugin
4. EDMC says it will have to restart
5. click through the dialogues
6. see error in terminal
7. notice EDMC does not restart itself

### Minimal reproducer
```nix

```
### Expected behaviour

At the very least no "ModuleNotFoundError: No module named 'requests'" error, ideally restarts also work.

### Screenshots

_No response_

### Relevant log output
```console
[...]
2026-10-21 16:30:52.233 UTC - INFO - 8457:126603289335680:8457 EDMarketConnector.AppWindow.onexit:2062: Destroying app window...
2026-10-21 16:30:52.237 UTC - INFO - 8457:126603289335680:8457 EDMarketConnector.AppWindow.onexit:2065: Done.
Traceback (most recent call last):
  File "/nix/store/xmbqjfkn9dw4aqxchrvf32kpi3a0zbln-source/EDMarketConnector.py", line 64, in <module>
    import killswitch
  File "/nix/store/xmbqjfkn9dw4aqxchrvf32kpi3a0zbln-source/killswitch.py", line 18, in <module>
    import requests
ModuleNotFoundError: No module named 'requests'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.05 (Yarara), 26.05.20261015.26f4107`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/z7wljwvrnj7dxl6srjdg6zw4hdzlgqjz-source`

### Notify maintainers

@jiriks74 @ToasterUwU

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576917
