From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/run0: persistentAuth does not seem to work
Date: Fri, 27 Nov 2026 17:31:25 +0000
Message-ID: <594271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594271
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Hi there!

After switching away from sudo to run0 I noticed that the persistentAuth option for run0 simply does not seem to work on my system no matter what I do. It seems to be independent of my graphical environment as I can reproduce it in a bare TTY as well.

### Steps to reproduce

1. enter a TTY and login
2. run `run0 true; run0 true`
3. observe that polkit asks for authentication both times, instead of persisting auth and only asking once.

### Expected behaviour

I would expect `run0 true; run0 true` to only ask for the password on the first invocation of run0, then persist for the default 5 minutes.

### Screenshots

https://github.com/user-attachments/assets/a8f3b1d7-f5cc-412b-9de8-ed7e943f78a6

### Relevant log output

```console
checking whether system-bus-name::1.553 is authorized for org.freedesktop.systemd1.manage-units
 subject is in session 26 (local=1 active=1)
 challenge (implicit_authorization = auth_admin_keep)
Authentication complete, is_authenticated = 1
Operator of unix-session:26 successfully authenticated as unix-user:user to gain TEMPORARY authorization for action org.freedesktop.systemd1.manage-units for system-bus-name::1.553 [run0 --chdir=/home/user -- true]
checking whether system-bus-name::1.556 is authorized for org.freedesktop.systemd1.manage-units
 subject is in session 26 (local=1 active=1)
 challenge (implicit_authorization = auth_admin_keep)
Operator of unix-session:26 successfully authenticated as unix-user:user to gain TEMPORARY authorization for action org.freedesktop.systemd1.manage-units for system-bus-name::1.556 [run0 --chdir=/home/user -- true]
```

### Additional context

I tried multiple things. I ruled out the sudo shim, using `run0` directly didn't help. the authentication agent didn't help either, i observed it using the ttyagent in a bare tty as well as in my graphical interface (hyprland)

I would love to provide more information / context but I'm not entirely sure what exactly would be useful here. Any guidance for this would be appreciated.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-rc3, NixOhEss, 26.11 (Zokor), 26.11.20261121.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/y90bn4bw72bffx351r9vy2v74l5mmd8p-source`

### Notify maintainers

@zimward @GrimmTheShrimp @kuflierl 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/594271
