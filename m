From: "peterwang" <peterwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/gdm:_warning:_not_applying_UID_change_of_user_=E2=80=98gd?= =?utf-8?q?m-greeter-2=E2=80=99_(60580_->_60579)_in_/etc/passwd?=
Date: Sun, 31 May 2026 13:33:02 +0000
Message-ID: <526368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526368
X-GitHub-Login: peterwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I just upgraded to `nixos-26.05` from `nixos-25.11` and got warnings while running `nixos-rebuild switch` :
```
...
warning: not applying UID change of user ‘gdm-greeter-2’ (60580 -> 60579) in /etc/passwd
warning: not applying UID change of user ‘gdm-greeter-3’ (60581 -> 60580) in /etc/passwd
warning: not applying UID change of user ‘gdm-greeter-4’ (60582 -> 60581) in /etc/passwd
setting up /etc...
...
```

content of file `/var/lib/nixos/uid-map`

```
...
  "gdm": 132,
  "gdm-greeter": 60578,
  "gdm-greeter-1": 60579,
  "gdm-greeter-2": 60580,
  "gdm-greeter-3": 60581,
  "gdm-greeter-4": 60582,
  "gdm-greeter-5": 60582,
...
```

content of `/etc/passwd`

```
...
gdm-greeter:x:60578:132::/run/gdm/home/gdm-greeter:/run/current-system/sw/bin/nologin
gdm-greeter-2:x:60580:132::/run/gdm/home/gdm-greeter-2:/run/current-system/sw/bin/nologin
gdm-greeter-3:x:60581:132::/run/gdm/home/gdm-greeter-3:/run/current-system/sw/bin/nologin
gdm-greeter-5:x:60582:132::/run/gdm/home/gdm-greeter-5:/run/current-system/sw/bin/nologin
gdm-greeter-4:x:60582:132::/run/gdm/home/gdm-greeter-4:/run/current-system/sw/bin/nologin
...
```
How should I do to get rid of these warnings, thanks!

### Steps to reproduce

Upgrade to `nixos-26.05` and run `nixos-rebuild switch`

### Expected behaviour

`nixos-rebuild switch` succeed without warnings 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260529.e8e446a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/mkjiaa6rqz1rxl9w8h1q56w1kc59ifb7-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/526368
