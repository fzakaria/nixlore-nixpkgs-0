From: "AbstractBeliefs" <AbstractBeliefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asterisk: fails to start due to incorrect documentation generation (taskpool)
Date: Thu, 14 May 2026 17:37:48 +0000
Message-ID: <520158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520158
X-GitHub-Login: AbstractBeliefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

With minimal/default configs, asterisk fails to start. It appears that a new `taskpool` module does not have correctly generated in-server documentation.

`taskpool` appears to have been released in late 2025: https://www.asterisk.org/taskpool-a-hunch-turned-performance-improvement/

### Steps to reproduce

Install a minimal asterisk configuration in `configuration.nix`:
```nix
  services.asterisk = {
    enable = true;
    confFiles = {
      "logger.conf" = ''
        [general]

        [logfiles]
        full => notice,warning,error,debug,verbose,dtmf,fax
      '';
    };
  };
```
Start the service. Observe its status with systemd.
```
$ sudo systemctl start asterisk.service
$ systemctl status asterisk.service 
× asterisk.service - Asterisk PBX server
     Loaded: loaded (/etc/systemd/system/asterisk.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2026-05-14 18:28:19 BST; 5s ago
   Duration: 1.581s
 Invocation: b779415470f04831b366ed6285fd5096
    Process: 10579 ExecStartPre=/nix/store/4s6za81m3v4nkz5m41fpw3k6b4mwg7as-unit-script-asterisk-pre-start/bin/asterisk-pre-start (code=exited, status=0/SUCCESS)
    Process: 10581 ExecStart=/nix/store/a9zfr37chin8mpb99av1jvw5fvjb4msx-asterisk-22.8.2/bin/asterisk -U asterisk -C /etc/asterisk/asterisk.conf -F (code=exited, status=0/SUCCESS)
   Main PID: 10582 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 31.8M
        CPU: 589ms

May 14 18:28:18 propus systemd[1]: Starting Asterisk PBX server...
May 14 18:28:18 propus systemd[1]: Started Asterisk PBX server.
May 14 18:28:19 propus systemd[1]: asterisk.service: Main process exited, code=exited, status=1/FAILURE
May 14 18:28:19 propus systemd[1]: asterisk.service: Failed with result 'exit-code'.
```
### Expected behaviour

Asterisk should start and run, even in a minimal configuration.

### Screenshots

_No response_

### Relevant log output

When starting a console attached version of asterisk, the following log lines are observed:
```console
$ sudo -u asterisk /nix/store/a9zfr37chin8mpb99av1jvw5fvjb4msx-asterisk-22.8.2/bin/asterisk -U asterisk -C /etc/asterisk/asterisk.conf -F -c     
'alwaysfork' is not compatible with console or remote console mode; ignored
Unable to access the running directory (Permission denied).  Changing to '/' for compatibility.
Asterisk 22.8.2, Copyright (C) 1999 - 2025, Sangoma Technologies Corporation and others.
Created by Mark Spencer <markster@digium.com>
Asterisk comes with ABSOLUTELY NO WARRANTY; type 'core show warranty' for details.
This is free software, with components licensed under the GNU General Public
License version 2 and other licenses; you are welcome to redistribute it under
certain conditions. Type 'core show license' for details.
=========================================================================
Running as user 'asterisk'
PBX UUID: 9468575f-9947-495f-8418-10002cf3db22
Cannot update type 'taskpool' in module 'stasis' because it has no existing documentation! If this module was recently built, run 'xmldoc reload' to refresh documentation, then load the module again
Stasis initialization failed.  ASTERISK EXITING!
```
With strace we can find the in-server documentation source: `openat(AT_FDCWD, "/var/lib/asterisk/documentation/core-en_US.xml", O_RDONLY) = 3`.

And we can check that there is no mention of `taskpool` here:
```console
$ grep "taskpool" /var/lib/asterisk/documentation/core-en_US.xml | wc -l
0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.10684.8fd9daa3db09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/fxi8lviscg8j27y7km48y7n6x34m8xqi-nixos-25.11/nixos`

### Notify maintainers

@auntieNeo @DerTim1 @yorickvP

(thank you each for your work)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520158
