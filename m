From: "guiniol" <guiniol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi: can't login or create local account with the 10.1.X
Date: Sun, 08 Mar 2026 21:11:13 +0000
Message-ID: <498025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498025
X-GitHub-Login: guiniol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After upgrading to versions 10.1.84 and 10.1.85, I am unable to login with my local user (not a Unifi Cloud account). I also tried wiping the whole data directory and starting from scratch, and that fails at the account creation step.

Going back to a version of the system before that update, I can login with no issues.

However, if I pin the version of Unifi, MongoDB and Java that are in the pre-update system and update the rest, I am still unable to login or create a new account starting from scratch.

### Steps to reproduce

Run `nix flake update` and `nixos rebuild switch`, and notice you cannot login into the unifi application.

### Expected behaviour

I would expect to continue being able to log into the unifi application.

### Screenshots

_No response_

### Relevant log output

Didn't find relevant logs under `/var/log/unifi`, but I get the following error message in the web UI:

When trying to log in:

```console
Login error
There was an error making that request. Please try again later.
```

When trying to create an ccount from scratch:

```console
Cannot configure Network Server
```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/m8k25fxcd6pvlbjzc4j48inlbddwlbiq-source'
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux
copying path '/nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.15, NixOS, 26.05 (Yarara), 26.05.20260306.e38213b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/guiniol/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/guiniol/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/guiniol/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/guiniol/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share`
 - nixpkgs: `/nix/store/m8k25fxcd6pvlbjzc4j48inlbddwlbiq-source`

### Notify maintainers

@globin  @Patryk27 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498025
