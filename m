From: "aarontrom" <aarontrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/snipe-it: Permission denied: '/run/keys/snipe-it/appkey' when setting up snipe-it
Date: Thu, 19 Mar 2026 10:14:53 +0000
Message-ID: <501276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501276
X-GitHub-Login: aarontrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am trying to host snipe-it and I encountered an error after setting up the snipe-it.nix configuration.
I think it would be super useful to see an example configuration for hosting snipe-it on NixOS, but I couldn't find one so far...

### Steps to reproduce

My very basic-first-steps config looks like this:
```nix
{ config, lib, pkgs, ... }:

{
  services.snipe-it = {
    enable = true;
    appKeyFile = "/run/keys/snipe-it/appkey";
  };

  # Create snipeit user and group
  users.users.snipeit = {
    isSystemUser = true;
    group = "snipeit";
    home = "/var/lib/snipeit";
  };
  users.groups.snipeit = {};

  ## Mail
  services.snipe-it.mail.user = "snipeit";
  services.snipe-it.mail.replyTo.address = "my@e-mail.com";
}
```
I created the according `/run/keys/snipe-it/appkey` file and it has the following permissions:
```
l /run/keys/snipe-it/appkey 
-rw-r----- 1 snipeit snipeit 47 19. Mär 10:39 /run/keys/snipe-it/appkey
```
When doing a `nixos-rebuild switch` it tries to start the systemd unit: `Process: 357521 ExecStart=/nix/store/i3sch9rf92iw5hm8qfk7lpfxwqjz2r8v-unit-script-snipe-it-setup-start/bin/snipe-it-setup-start (code=exited, status=1/FAILURE)` and it fails.

The exact error is:
`10:40:06 USER snipe-it-setup-start[357532]: PermissionError: [Errno 13] Permission denied: '/run/keys/snipe-it/appkey'`

### Expected behaviour

I expected the `snipe-it-setup.service - Preparation tasks for snipe-it` to start successfully.

### Screenshots

_No response_

### Relevant log output
```console
warning: the following units failed: snipe-it-setup.service
× snipe-it-setup.service - Preparation tasks for snipe-it
     Loaded: loaded (/etc/systemd/system/snipe-it-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Thu 2026-03-19 10:40:06 CET; 423ms ago
 Invocation: 0a0644f823f14ea4886cccd39f6671a1                                                                         
    Process: 357521 ExecStart=/nix/store/i3sch9rf92iw5hm8qfk7lpfxwqjz2r8v-unit-script-snipe-it-setup-start/bin/snipe-it-setup-start (code=exited, status=1/FAILURE)
   Main PID: 357521 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 6.7M                                                                                                     
        CPU: 74ms                                  

Mär 19 10:40:06 USER systemd[1]: Starting Preparation tasks for snipe-it...     
Mär 19 10:40:06 USER snipe-it-setup-start[357532]: Traceback (most recent call last):
Mär 19 10:40:06 USER snipe-it-setup-start[357532]:   File "/nix/store/0w29wm5lncynhjrf4q2z4kxhwzh23avv-replace-secret/bin/replace-secret", line 22, in <module>
Mär 19 10:40:06 USER snipe-it-setup-start[357532]:     with open(args.secret_file) as sf, open(args.file, 'r+') as f:
Mär 19 10:40:06 USER snipe-it-setup-start[357532]:          ~~~~^^^^^^^^^^^^^^^^^^
Mär 19 10:40:06 USER snipe-it-setup-start[357532]: PermissionError: [Errno 13] Permission denied: '/run/keys/snipe-it/appkey'
Mär 19 10:40:06 USER systemd[1]: snipe-it-setup.service: Main process exited, code=exited, status=1/FAILURE
Mär 19 10:40:06 USER systemd[1]: snipe-it-setup.service: Failed with result 'exit-code'.
Mär 19 10:40:06 USER systemd[1]: Failed to start Preparation tasks for snipe-it.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/v213dqgq3chp8h41c24qkrydpkvq1q4d
-nixos-system-USER-26.05.20260123.c5296fd/bin/switch-to-configuration switch' returned non-zero exit status 4.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260123.c5296fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/8hx8jwa24q6rkzhca9iqy5ckk9rbphi1-source`

### Notify maintainers

Hey @yayayayaka - maybe you know what the problem is?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501276
