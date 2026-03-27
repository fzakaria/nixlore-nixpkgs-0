From: "RoccoRakete" <RoccoRakete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sabnzbd: Fails initial start
Date: Fri, 27 Mar 2026 20:52:45 +0000
Message-ID: <504224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504224
X-GitHub-Login: RoccoRakete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When enabling the sabnzbd service, sabnzbd fails to start initially because its trying to merge the `sabnzbd.ini`. (See logs).
When I create an empty file manually before starting sabnzbd, everything is working fine.

### Steps to reproduce

enable `services.sabnzbd`

### Expected behaviour

Since using a config file is deprecated, sabnzbd should start without this config file.

### Screenshots

_No response_

### Relevant log output
```console
ERROR   stderr) warning: the following units failed: sabnzbd.service
ERROR   stdout) × sabnzbd.service - sabnzbd server
ERROR   stdout)      Loaded: loaded (/etc/systemd/system/sabnzbd.service; enabled; preset: ignored)
ERROR   stdout)      Active: failed (Result: exit-code) since Fri 2026-03-27 21:31:00 CET; 299ms ago
ERROR   stdout)  Invocation: 025bc2da23cd45559420fbd638374308
ERROR   stdout)     Process: 29770 ExecStartPre=/nix/store/hkw1fzigh8qd999zlyal5yrsbdq694d8-unit-script-sabnzbd-pre-start/bin/sabnzbd-pre-start (code=exited, status=1/FAILURE)
ERROR   stdout)          IP: 0B in, 0B out
ERROR   stdout)          IO: 0B read, 0B written
ERROR   stdout)    Mem peak: 12.3M
ERROR   stdout)         CPU: 100ms
ERROR   stdout) 
ERROR   stdout) Mär 27 21:31:00 nixosmedia systemd[1]: Starting sabnzbd server...
ERROR   stdout) Mär 27 21:31:00 nixosmedia sabnzbd-pre-start[29797]: Traceback (most recent call last):
ERROR   stdout) Mär 27 21:31:00 nixosmedia sabnzbd-pre-start[29797]:   File "/nix/store/jk124ww1dlhqqhg3nfs38q78cqz0frl0-config_merge.py", line 16, in <module>
ERROR   stdout) Mär 27 21:31:00 nixosmedia sabnzbd-pre-start[29797]:     raise Exception(f"Instructed to merge {path} but not found or not a file")
ERROR   stdout) Mär 27 21:31:00 nixosmedia sabnzbd-pre-start[29797]: Exception: Instructed to merge /var/lib/sabnzbd/sabnzbd.ini but not found or not a file
ERROR   stdout) Mär 27 21:31:00 nixosmedia systemd[1]: sabnzbd.service: Control process exited, code=exited, status=1/FAILURE
ERROR   stdout) Mär 27 21:31:00 nixosmedia systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
ERROR   stdout) Mär 27 21:31:00 nixosmedia systemd[1]: Failed to start sabnzbd server.
ERROR  failure) Child process exited with error code: 4
ERROR Failed to complete requested operation - Last 1 lines of logs:
ERROR  failure) Child process exited with error code: 4
```
### Additional context
``` 
  services.sabnzbd = {
    enable = true;
    configFile = null;
    openFirewall = true;
    user = "martin";
    group = "users";
    settings = {
      allowConfigWrite = true;
      misc = {
        host = vars.ip_srv1;
        bandwidth_max = "60MB/s";
      };
      servers."Eweka" = {
        displayname = "Eweka.nl";
        host = "news.eweka.nl";
        name = "Eweka";
        required = true;
      };
    };
  };

 ```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/rscknp3kxzynk2aq40fijaj7r6zpl4hi-nixos-24.11.716288.d02d88f8de5b/nixos`

### Notify maintainers

@SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504224
