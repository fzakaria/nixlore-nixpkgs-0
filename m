From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/account-utils: Error message displayed on login
Date: Tue, 18 Aug 2026 22:09:55 +0000
Message-ID: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I have a `systemd-homed` user, and just enabled `security.account-utils.enable = true`.
When I login using a normal NixOS account, I have no issues

```
$ sudo login
kestrel login: staticuser
Password: 

[staticuser@kestrel:~]$
```

But when I attempt to login with my `systemd-homed` user, I see an error message before I'm logged in

```
$ sudo login
kestrel login: homeduser
Password: 
Crypt alogrithm of hash is not supported
[homeduser@kestrel:~]$
```

### Steps to reproduce

```nix
sevices.homed.enable = true
security.account-utils.enable = true
```

Create a homed user

Login

### Expected behaviour

There should not be any error message, as /etc/shadow is not required for logging in with a `systemd-homed` account.

### Screenshots

_No response_

### Relevant log output

(my homed account is `skye`)

```console
Aug 18 17:11:50 kestrel systemd[1]: Starting Daemon to access passwd, shadow and for authentication...
Aug 18 17:11:50 kestrel systemd[1]: Started Daemon to access passwd, shadow and for authentication.
Aug 18 17:11:50 kestrel audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=pwaccessd comm="systemd" exe="/nix/store/v8kak0kglp9jhkn1siq5zrplkqb8xpc6-systemd-btf-261.1/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Aug 18 17:11:50 kestrel pwaccessd[10960]: verify_password failed: The used salt is not supported by libcrypt
Aug 18 17:11:50 kestrel pwaccessd[10960]: verify_password failed: The used salt is not supported by libcrypt
Aug 18 17:11:50 kestrel login[10953]: pam_unix_ng(login:auth): pwaccess verify failed: The used salt is not supported by libcrypt
Aug 18 17:11:50 kestrel login[10953]: pam_unix_ng(login:auth): pwaccessd not running, using internal fallback code
Aug 18 17:11:50 kestrel login[10953]: pam_unix_ng(login:auth): crypt algo of hash is not supported
Aug 18 17:11:50 kestrel login[10953]: gkr-pam: unable to locate daemon control file
Aug 18 17:11:50 kestrel login[10953]: gkr-pam: stashed password to try later in open session
Aug 18 17:11:50 kestrel audit[10953]: AUDIT1100 pid=10953 uid=0 auid=60188 ses=3 msg='op=PAM:authentication grantors=pam_systemd_home,pam_gnome_keyring,pam_systemd_home acct="skye" exe="/nix/store/mi6lawlrw5m3s8g3wkf9spwpqbx604fc-shadow-4.20.0/bin/login" hostname=kestrel addr=? terminal=/dev/pts/1 res=success'
Aug 18 17:11:50 kestrel audit[10953]: AUDIT1101 pid=10953 uid=0 auid=60188 ses=3 msg='op=PAM:accounting grantors=pam_systemd_home acct="skye" exe="/nix/store/mi6lawlrw5m3s8g3wkf9spwpqbx604fc-shadow-4.20.0/bin/login" hostname=kestrel addr=? terminal=/dev/pts/1 res=success'
Aug 18 17:11:50 kestrel audit[10953]: AUDIT1103 pid=10953 uid=0 auid=60188 ses=3 msg='op=PAM:setcred grantors=pam_systemd_home,pam_gnome_keyring,pam_systemd_home acct="skye" exe="/nix/store/mi6lawlrw5m3s8g3wkf9spwpqbx604fc-shadow-4.20.0/bin/login" hostname=kestrel addr=? terminal=/dev/pts/1 res=success'
Aug 18 17:11:50 kestrel login[10953]: pam_unix_ng(login:session): session opened for user skye(uid=60188) by skye(uid=0)
```

### Additional context

This may be an upstream bug, but it could also be a NixOS PAM misconfiguration or other issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260817.ec2d622`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ab93n7qqycnn3xfdnav0wnqqigvddd5r-source`

### Notify maintainers

@LordGrimmauld 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554085
