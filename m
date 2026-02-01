From: "Dambarioid" <Dambarioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xray: Credential Issue
Date: Sun, 01 Feb 2026 04:31:02 +0000
Message-ID: <485836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485836
X-GitHub-Login: Dambarioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi there, when we building the xray config like:
{ config, pkgs, lib, ... }:
{
   services.xray = {
      settingsFile = "/etc/nixos/xray/config.json";
      enable = true;
   };
}
we have the iisue like 
Feb 01 07:03:49 nixos xray-start[26654]: 2026/02/01 07:03:49.038371 [Info] infra/conf/serial: Reading config: &{Name:/run/credentials/xray.service/config.j>
Feb 01 07:03:49 nixos xray-start[26654]: Failed to start: main: failed to load config files: [/run/credentials/xray.service/config.json] > infra/conf: fail>
Feb 01 07:03:49 nixos systemd[1]: xray.service: Main process exited, code=exited, status=23/n/a
Feb 01 07:03:49 nixos systemd[1]: xray.service: Failed with result 'exit-code'.

### Steps to reproduce

just make like 
{ config, pkgs, lib, ... }:
{
  services.xray = {
    settingsFile = "/etc/nixos/xray/config.json";
    enable = true;
  };
}

### Expected behaviour

Working fine with this config I think

### Screenshots

_No response_

### Relevant log output

```console
✗ nh os switch /etc/nixos -H yahal
> Building NixOS configuration
Finished at 07:03:47 after 14s
> Activating configuration
Checking switch inhibitors... done
activating the configuration...
reloading user units for yahal...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
warning: the following units failed: xray.service
Error: 
   0: Activation (test) failed
   1: Activating configuration (exit status Exited(4))

Location:
   src/commands.rs:544


✗ systemctl status xray.service
× xray.service - xray Daemon
     Loaded: loaded (/etc/systemd/system/xray.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Sun 2026-02-01 07:03:49 MSK; 20min ago
   Duration: 26ms
 Invocation: 6246d0a1afe74e409726d97507abc224
    Process: 26654 ExecStart=/nix/store/kzbn43smypivcgkhxldq58bdrrcvkwpj-unit-script-xray-start/bin/xray-start (code=exited, status=23)
   Main PID: 26654 (code=exited, status=23)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 4M
        CPU: 45ms

Feb 01 07:03:48 nixos systemd[1]: Starting xray Daemon...
Feb 01 07:03:49 nixos systemd[1]: Started xray Daemon.
Feb 01 07:03:49 nixos xray-start[26654]: Xray 25.12.8 (Xray, Penetrates Everything.) Custom (go1.25.5 linux/amd64)
Feb 01 07:03:49 nixos xray-start[26654]: A unified platform for anti-censorship.
Feb 01 07:03:49 nixos xray-start[26654]: 2026/02/01 07:03:49.038371 [Info] infra/conf/serial: Reading config: &{Name:/run/credentials/xray.service/config.j>
Feb 01 07:03:49 nixos xray-start[26654]: Failed to start: main: failed to load config files: [/run/credentials/xray.service/config.json] > infra/conf: fail>
Feb 01 07:03:49 nixos systemd[1]: xray.service: Main process exited, code=exited, status=23/n/a
Feb 01 07:03:49 nixos systemd[1]: xray.service: Failed with result 'exit-code'.
lines 1-20/20 (END)
```

### Additional context

If i made an issue I'm terrible sorry for this.
Also my friend made like this:
{ config, pkgs, lib, ... }:
{
  services.xray = {
    enable = true;
    settingsFile = config.age.secrets.xray.path;
  };

  systemd.services.xray.serviceConfig = {
    LoadCredential = "config.json:${config.age.secrets.xray.path}";
    ExecStart = lib.mkForce "${pkgs.xray}/bin/xray -c \${CREDENTIALS_DIRECTORY}/config.json";
  }; 
but it feels something weird


### System metadata

➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@iopq 

---

**Note for maintainers:**

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485836
