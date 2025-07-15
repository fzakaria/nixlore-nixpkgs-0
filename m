From: "ResponsiblyUnranked" <ResponsiblyUnranked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: The 'command not found' error message is broken when using the fish shell
Date: Tue, 15 Jul 2025 23:00:06 +0000
Message-ID: <425613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425613
X-GitHub-Login: ResponsiblyUnranked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When using the fish shell and I try to run a command that doesn't exist I get a weird error about a SQLite database. When running the same non-existent command in bash I get the correct error message (see screenshot).

My only guess is perhaps it's a permissions error, and fish shell is not able to access the SQLite database?

**The reason I believe this is a bug an not user error is because I've followed the official guide on setting the default shell from the NixOS Wiki, and this issue exists.**

(https://wiki.nixos.org/wiki/Command_Shell) and (https://wiki.nixos.org/wiki/Fish)

### Steps to reproduce

1. Under the `users.users.[USER]` within `configuration.nix` add `shell = pkgs.fish;` to set the default shell to fish and make sure you have `programs.fish.enable = true;` in the configuration too. (This also applies when using `users.defaultUserShell = pkgs.fish;` also)
2. Run a command that doesn't exist, observe a failure to display the correct 'command not found' error message.
3. Run the same command in bash and observe a normal error message.

### Expected behaviour

For the provided screenshot, I would expect the error message to be `fish: Unknown command: foobar`

### Screenshots

https://github.com/user-attachments/assets/3381dfbc-6321-487b-8e25-b36485a68f4e

### Relevant log output
```console
DBI connect('dbname=/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite','',...) failed: unable to open database file at /run/current-system/sw/bin/command-not-found line 13.
cannot open database `/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite' at /run/current-system/sw/bin/command-not-found line 13.
```
### Additional context

Although this has been closed, I believe it's an example of another user experiencing the same problem:

https://github.com/fish-shell/fish-shell/issues/2691

It's also interesting to note that running `sudo foobar` results in the correct `sudo: foobar: command not found` although this doesn't look like the fish error message, so I'm not sure if the root user is running this under fish shell (presumably not).

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250713.dfcd5b9`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.4`
- nixpkgs: `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source`

### Notify maintainers

@adamcstephens @cole-h @winterqt @SigmaSquadron @R-VdP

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425613
