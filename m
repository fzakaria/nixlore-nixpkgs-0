From: "willowispll" <willowispll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rwt89: drivers break/wifi drops with 5g
Date: Sat, 28 Mar 2026 17:21:53 +0000
Message-ID: <504420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504420
X-GitHub-Login: willowispll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

when using a laptop with rtw89_8852be cant connect to any 5g networks or connection (and the whole networkstack) drops till reboot 

drivers are outdated and i think we should update to https://github.com/morrownr/rtw89

### Steps to reproduce

1. install nixos on a system with rtw89_8852be
2. try to connect to 5g network

### Expected behaviour

it expected not to drop conection and not to crash ig

### Screenshots

_No response_

### Relevant log output

```console
[willowispll@amygdala:~]$ sudo dmesg | grep -i rtw89 | tail -n 20
[ 198.908782] rtw89_8852be 0000:01:00.0: no tx fwcmd resource
[ 198.908787] rtw89_8852be 0000:01:00.0: failed to send h2c
[ 198.908796] rtw89_8852be 0000:01:00.0: no tx fwcmd resource
[ 198.908801] rtw89_8852be 0000:01:00.0: failed to send h2c
[ 198.908809] rtw89_8852be 0000:01:00.0: no tx fwcmd resource
```

### Additional context

_No response_

### System metadata

```[willowispll@amygdala:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: "x86_64-linux"
 - host os: Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.31.3
 - nixpkgs: /nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source
```


### Notify maintainers

the driver package is so outdated that i could not find it in nixpkgs but we have this
https://github.com/NixOS/nixpkgs/pull/129325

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504420
