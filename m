From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgbackup: Some options (--wait-lock, verbosity) do not get passed to borg create command
Date: Tue, 20 Jan 2026 08:27:00 +0000
Message-ID: <481881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481881
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Adding `--lock-wait=60` to `extraCreateArgs` option does not make borg wait for lock like normal. I can confirm the option is being passed to the command (I can see it in `systemctl watch`) but perhaps it is interacting strangely with wrapper.

I can see this output using `journalctl`:
```
Failed to create/acquire the lock /path/to/repo/lock.exclusive (timeout).
```
I put the log level up to `--verbose` to troubleshoot and that also did not seem to be passed to the command.

`--progress` does seem to work, as does the `exclude`, which I tested because it gets passed to the command in the same way

### Steps to reproduce

Import this borg module. It will create a directory at your root `/borgTest`, probably change those paths to somewhere safer and use at your own risk. Generates a couple of text files, a directory (that is excluded) and 1M files populated with random data to back up.
```
{ pkgs, ... }:

{
  services.borgbackup.jobs."Test" = {
    startAt = "*:00/1";
    readWritePaths = [ "/borgTest" ];
    preHook = ''
      echo Commenced
    '';
    postHook = ''
      echo Completed
    '';
    paths = "/borgTest/files";
    exclude = [ "/borgTest/files/exclDir" ];
    extraCreateArgs = [
      "--lock-wait=120"
      "--verbose"
      "--progress"
    ];
    repo = "borgTest/repo";
    encryption.mode = "none";
  };

  systemd.services = {
    "BorgTestLock" = {
      startAt = "*:00/2:30";
      path = [ pkgs.borgbackup ];
      script = ''
        borg with-lock /borgTest/repo sleep 1m
      '';
    };
    "BorgTestGenFiles" = {
      startAt = "*:00/1:45";
      script = ''
        mkdir -p /borgTest/files
        mkdir -p /borgTest/repo
        head -c 1M </dev/urandom >/borgTest/files/file1
        echo "Some text here" >/borgTest/files/file2
        mkdir -p /borgTest/files/exclDir
        head -c 1M </dev/urandom >/borgTest/files/exclDir/file3
        echo "Some different text here" >/borgTest/files/exclDir/file4
      '';
    };
  };
}
```
### Expected behaviour

Verbose output (you'd see things like 'Creating archive at…'), and waits the 30s it should take for lock to be released. Instead it fails immediately when the repo is locked.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@dotlambda @Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481881
