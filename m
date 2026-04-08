From: "MadCatterDev" <MadCatterDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.autosuspend: Sometimes inserts space between every character in ExternalCommand check
Date: Wed, 08 Apr 2026 18:33:29 +0000
Message-ID: <508029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508029
X-GitHub-Login: MadCatterDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When using an ExternalCommand activity check with services.autosuspend, some of the time an error like the following will be printed when running nixos-rebuild. It seems to be inserting a space between every character in the command string. This happens regardless of whether the config file with this config has been modified recently or not, and it doesn't happen every time.
```
Apr 08 12:54:43 nixos autosuspend[137101]:   File "/nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/lib/python3.13/site-packages/autosuspend/checks/command.py", line 19, in raise_severe_if_command_not_found
Apr 08 12:54:43 nixos autosuspend[137101]:     raise SevereCheckError(f"Command '{' '.join(error.cmd)}' does not exist")
Apr 08 12:54:43 nixos autosuspend[137101]: autosuspend.checks.SevereCheckError: Command 'b a s h   ' / h o m e / r u b y / . l o c a l / b i n / c a f f e i n e c h e c k '' does not exist
```

### Steps to reproduce

This is the relevant part of the config that I'm using:
```
  services.autosuspend = {
    enable = true;
    checks = {
      LogindSessionsIdle = {
        types = "tty,x11,wayland";
        states = "active,online";
        classes = "user";
      };
      ExternalCommand = {
        command = "bash '/home/ruby/.local/bin/caffeinecheck'";
      };
    };
    wakeups = {
      SystemdTimer = {
        match = "nixos-upgrade\\.timer";
      };
    };
  };
```

### Expected behaviour

It should just build normally every time.

### Screenshots

_No response_

### Relevant log output

```console
[ruby@nixos:/etc/nixos]$ sudo nixos-rebuild switch
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for ruby...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
warning: the following units failed: autosuspend.service
× autosuspend.service - A daemon to suspend your server in case of inactivity
     Loaded: loaded (/etc/systemd/system/autosuspend.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2026-04-08 12:54:43 CDT; 86ms ago
   Duration: 461ms
 Invocation: 9f7e8703bfe24c50a48a3db004ecb053
       Docs: https://autosuspend.readthedocs.io/en/latest/systemd_integration.html
    Process: 137101 ExecStart=/nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/bin/autosuspend -l /nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/etc/autosuspend-logging.conf -c /nix/store/id7pdrin2qh3mm3f4xdiamfl13gq1h4b-autosuspend.conf daemon (code=exited, status=1/FAILURE)
   Main PID: 137101 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 11.3M read, 0B written
   Mem peak: 40.9M
        CPU: 332ms

Apr 08 12:54:43 nixos autosuspend[137101]:            ~~~~~~~~~~~^^
Apr 08 12:54:43 nixos autosuspend[137101]:   File "/nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/lib/python3.13/site-packages/autosuspend/checks/command.py", line 46, in check
Apr 08 12:54:43 nixos autosuspend[137101]:     raise_severe_if_command_not_found(error)
Apr 08 12:54:43 nixos autosuspend[137101]:     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
Apr 08 12:54:43 nixos autosuspend[137101]:   File "/nix/store/flpc3rvrzq65mjjs3fbz9a4nfsgqpqkc-autosuspend-9.0.0/lib/python3.13/site-packages/autosuspend/checks/command.py", line 19, in raise_severe_if_command_not_found
Apr 08 12:54:43 nixos autosuspend[137101]:     raise SevereCheckError(f"Command '{' '.join(error.cmd)}' does not exist")
Apr 08 12:54:43 nixos autosuspend[137101]: autosuspend.checks.SevereCheckError: Command 'b a s h   ' / h o m e / r u b y / . l o c a l / b i n / c a f f e i n e c h e c k '' does not exist
Apr 08 12:54:43 nixos systemd[1]: autosuspend.service: Main process exited, code=exited, status=1/FAILURE
Apr 08 12:54:43 nixos systemd[1]: autosuspend.service: Failed with result 'exit-code'.
Apr 08 12:54:43 nixos systemd[1]: autosuspend.service: Consumed 332ms CPU time, 40.9M memory peak, 11.3M read from disk.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/x18i487li7zksmlrcs84qp5vm8zrym3x-nixos-system-nixos-25.11.8919.d96b37bbeb98/bin/switch-to-configuration switch' returned non-zero exit status 4.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.8919.d96b37bbeb98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/h4n5jn920f6rg2fb8syiiyb6a8lh6wp6-nixos-25.11/nixos`

### Notify maintainers

@xlambein 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508029
