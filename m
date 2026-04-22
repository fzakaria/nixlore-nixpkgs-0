From: "krystianhub" <krystianhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/beszel: Non-existing Beszel Hub ExecStartPre command
Date: Wed, 22 Apr 2026 22:31:01 +0000
Message-ID: <512567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512567
X-GitHub-Login: krystianhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Currently the module **services.beszel.hub** produces systemd unit file that contains this line:
```
ExecStartPre=/nix/store/78zrj3d8k8nmljby7ccyikizs95ca6aa-beszel-0.18.6/bin/beszel-hub history-sync
```

However, upon systemd unit startup (beszel-hub.service) I've noticed this one specific command fails every time:

```
beszel-hub[229051]: Error: unknown command "history-sync" for "beszel"
```

I did a quick look through **help** menu of the **beszel-hub** command:

```
Usage:
  beszel [command]

Available Commands:
  health      Check health of running hub
  migrate     Executes app DB migration scripts
  serve       Starts the web server (default to 127.0.0.1:8090 if no domain is specified)
  superuser   Manage superusers
  update      Update beszel to the latest version

Flags:
      --dev                    enable dev mode, aka. printing logs and sql statements to the console
      --dir string             the PocketBase data directory (default "beszel_data")
      --encryptionEnv string   the env variable whose value of 32 characters will be used
                               as encryption key for the app settings (default none)
  -h, --help                   help for beszel
      --queryTimeout int       the default SELECT queries timeout in seconds (default 30)
  -v, --version                version for beszel

```

and found no information about it. 
I even went through the git history of the project at https://github.com/henrygd/beszel and couldn't find anything about "**history-sync**" subcommand.

I'd advise to remove the following line:
https://github.com/NixOS/nixpkgs/blob/10e7ad5bbcb421fe07e3a4ad53a634b0cd57ffac/nixos/modules/services/monitoring/beszel-hub.nix#L74

### Steps to reproduce

- enable beszel hub via **services.beszel.hub.enable** toggle
- nixos-switch
- confirm the "history-sync" is indeed in a generated unit file via **systemctl cat beszel-hub**
- look through **journalctl -u beszel-hub** logs to find the following error: 
  - **unknown command "history-sync" for "beszel"**

### Expected behaviour

I'd expect no "unknown command" errors in journald.

### Screenshots

_No response_

### Relevant log output

```console
beszel-hub[229051]: Error: unknown command "history-sync" for "beszel"
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.82, NixOS, 25.11 (Xantusia), 25.11.20260419.e07580d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/6db66vpld3nina2hjv4y4rdi67ckzs9j-source`

### Notify maintainers

@BonusPlay 
@arunoruto 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512567
