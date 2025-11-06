From: "nofishleft" <nofishleft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iceshelf: ModuleNotFoundError: No module named 'ConfigParser
Date: Thu, 06 Nov 2025 08:30:56 +0000
Message-ID: <459073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459073
X-GitHub-Login: nofishleft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Old python2 version of iceshelf, being packaged as a python3 app, causing a ModuleNotFoundError when running.

### Steps to reproduce

1. Using nixos 25.05 (2025-10-14), but a newer 25.05, and unstable should also reproduce this
2. Run `nix run nixpkgs#iceshelf`
3. Get error `ModuleNotFoundError: No module named 'ConfigParser'`

### Expected behaviour

No module import error. Should print a message about missing command line arguments, or invalid config file.

### Screenshots

_No response_

### Relevant log output
```console
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/bin/.iceshelf-wrapped:235: SyntaxWarning: "is" with 'int' literal. Did you mean "=="?
  if e.errno is 2:
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/bin/.iceshelf-wrapped:517: SyntaxWarning: "is not" with 'int' literal. Did you mean "!="?
  if k.lower().find(cmdline.find.decode('utf-8').lower()) is not -1:
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/bin/.iceshelf-wrapped:534: SyntaxWarning: "is not" with 'int' literal. Did you mean "!="?
  if e.errno is not 17:
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/lib/python3.12/site-packages/modules/configuration.py:52: SyntaxWarning: "is not" with 'int' literal. Did you mean "!="?
  if len(version) is not 3:
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/lib/python3.12/site-packages/modules/configuration.py:191: SyntaxWarning: "is not" with 'str' literal. Did you mean "!="?
  elif config.get("options", "max keep") is not "":
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/lib/python3.12/site-packages/modules/configuration.py:254: SyntaxWarning: "is not" with 'int' literal. Did you mean "!="?
  if e.errno is not 17:
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/lib/python3.12/site-packages/modules/configuration.py:269: SyntaxWarning: "is not" with 'int' literal. Did you mean "!="?
  if e.errno is not 17:
/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/lib/python3.12/site-packages/modules/configuration.py:284: SyntaxWarning: "is not" with 'int' literal. Did you mean "!="?
  if e.errno is not 17:
Traceback (most recent call last):
  File "/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/bin/.iceshelf-wrapped", line 42, in <module>
    import modules.configuration as configuration
  File "/nix/store/jdargnxqqva44b811gxm037darqzjp0x-iceshelf-unstable-2019-07-03/lib/python3.12/site-packages/modules/configuration.py", line 1, in <module>
    import ConfigParser
ModuleNotFoundError: No module named 'ConfigParser'
```
### Additional context

The nixos module uses an old python2 version of iceshelf, but is packaged as if it was python3.

Current revision in 25.05 and unstable is 26768dde3fc54fa412e523eb8f8552e866b4853b:
https://github.com/NixOS/nixpkgs/blob/ca534a76c4afb2bdc07b681dbc11b453bab21af8/pkgs/by-name/ic/iceshelf/package.nix#L18
https://github.com/NixOS/nixpkgs/blob/b3d51a0365f6695e7dd5cdf3e180604530ed33b4/pkgs/by-name/ic/iceshelf/package.nix#L18

This revision of iceshelf uses `import ConfigParser`, ConfigParser is the python2 name of the module, configparser is the python3 name:
https://github.com/mrworf/iceshelf/blob/26768dde3fc54fa412e523eb8f8552e866b4853b/modules/configuration.py#L1

Changing the package to treat it as a python2, or updating iceshelf to a revision that supports python3 should fix this.

### System metadata
```
[phush@rishaan-nas:~/nix-config]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.52, NixOS, 25.05 (Warbler), 25.05.20251014.a493e93`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvx7qn6l7bbmq354d188ik8s06lmzg4s-source`
```
### Notify maintainers

@mmahut

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459073
