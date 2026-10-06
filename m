From: "BackSlasher" <BackSlasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: completion line split between stdout and stderr (minor)
Date: Tue, 06 Oct 2026 10:35:04 +0000
Message-ID: <570832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570832
X-GitHub-Login: BackSlasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`print_result` writes "Done. The new configuration is" to STDERR, and then writes new store path to STDOUT, while explicitly flushing (`print(result, flush=True)`) to force Python to print them out correctly. If there's something between the process and the tty (e.g. SSH), the buffers might not interleave the way the code wants, causing things like:
```
nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
/nix/store/15fx5mm1ihzn80x5icvxwivaf414699l-nixos-system-STUFF-26.11.20261001.STUFF
Done. The new configuration is ~$
```
(note the shell prompt because no newline in stderr)

As an aside, stable is affected too. I chose "unstable" because that's what I'm personally running.

## Suggestions to fix
1. Print stdout and stderr as independents (stderr gets its own full line),
2. only print the human-friendly stderr if `sys.stderr.isatty()`

Happy to submit a PR

### Steps to reproduce

1. Run `ssh host 'sudo nixos-rebuild switch --flake ...'`
2. Watch output at the end. Sometimes instead of 
```
Done. The new configuration is /nix/store/15fx5mm1ihzn80x5icvxwivaf414699l-nixos-system-STUFF-26.11.20261001.STUFF
```
You might get
```
/nix/store/15fx5mm1ihzn80x5icvxwivaf414699l-nixos-system-STUFF-26.11.20261001.STUFF
Done. The new configuration is $
```
where `$` is the prompt for the next shell command

### Expected behaviour

User sees consistently
```
Done. The new configuration is /nix/store/15fx5mm1ihzn80x5icvxwivaf414699l-nixos-system-STUFF-26.11.20261001.STUFF
```
Even via SSH

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I used LLM (Claude Opus 5) to locate the problem, but reviewed the code and the issue myself.

### System metadata

[nitz@athena:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (18.7 KiB download, 60.0 KiB unpacked):
  /nix/store/rplwbx3hgs4wzc9hcs6r3cgp9r048fgl-stdenv-linux
copying path '/nix/store/rplwbx3hgs4wzc9hcs6r3cgp9r048fgl-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/570832
