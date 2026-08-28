From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sabnzbd: 5.1.2 in master breaks due to missing Python library hachoir
Date: Fri, 28 Aug 2026 17:45:42 +0000
Message-ID: <557457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557457
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Latest version in master requires a new dependency on the hachoir Python library and fails to start without it.

### Steps to reproduce

Install sabnzbd and try to run it.

### Expected behaviour

It should run.

### Screenshots

_No response_

### Relevant log output
```console
Aug 28 10:35:01 arrakis.bitgnome.net systemd[1]: Starting sabnzbd server...
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]: Traceback (most recent call last):
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]:   File "/nix/store/644455yf9wyva6lzhlh20s2l2pypia7c-sabnzbd-5.1.2/SABnzbd.py", line 66, in <module>
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]:     import sabnzbd
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]:   File "/nix/store/644455yf9wyva6lzhlh20s2l2pypia7c-sabnzbd-5.1.2/sabnzbd/__init__.py", line 84, in <module>
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]:     import sabnzbd.misc as misc
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]:   File "/nix/store/644455yf9wyva6lzhlh20s2l2pypia7c-sabnzbd-5.1.2/sabnzbd/misc.py", line 48, in <module>
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]:     from hachoir.parser import createParser as hachoir_create_parser
Aug 28 10:35:02 arrakis.bitgnome.net sabnzbd[2829]: ModuleNotFoundError: No module named 'hachoir'
Aug 28 10:35:02 arrakis.bitgnome.net systemd[1]: sabnzbd.service: Control process exited, code=exited, status=1/FAILURE
Aug 28 10:35:02 arrakis.bitgnome.net systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
Aug 28 10:35:02 arrakis.bitgnome.net systemd[1]: Failed to start sabnzbd server.
```
### Additional context

_No response_

### System metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2, NixOS, 26.11 (Zokor), 26.11.20260826.9fbb54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ww3132d3ajq53n9xx2s8mic73jk91j4r-source`
```
### Notify maintainers

@jojosch @adamcstephens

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557457
