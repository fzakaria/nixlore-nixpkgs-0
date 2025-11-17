From: "scarlet-storm" <scarlet-storm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: curl: c-ares support breaks darwin sandbox
Date: Mon, 17 Nov 2025 17:12:09 +0000
Message-ID: <462625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462625
X-GitHub-Login: scarlet-storm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After enabling c-ares support in https://github.com/NixOS/nixpkgs/pull/451579 , curl no longer uses nss for resolving host names. The same can be verified using strace. curl & by extension probably libcurl no longer connects to nscd socket for hostname resolution & instead uses the dns server listed in /etc/resolv.conf.

### Steps to reproduce

Before https://github.com/NixOS/nixpkgs/pull/451579
```
❯ nix shell "nixpkgs/932e4fee6474e2cd152d180f105a868acb9b6c6c#curl" -c strace -f -e sendto -- curl -s https://search.nixos.org 2>&1 | grep nixos.org
[pid 1016194] sendto(5, "\2\0\0\0\16\0\0\0\21\0\0\0search.nixos.org\0", 29, MSG_NOSIGNAL, NULL, 0) = 29
```
Now after enabling c-ares support.
```
❯ nix shell "nixpkgs/b5b99c73d807b4b1c1988fd360aefd5a1455769c#curl" -c strace -f -e sendto -- curl -s https://search.nixos.org 2>&1 | grep nixos.org
```
 In the full trace it can be seen that nss is not used, and raw dns server list from /etc/resolv.conf is used instead.

### Expected behaviour

libcurl should use nss by default, since it's the expected default behaviour.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Change also seems to have caused other regressions like https://github.com/NixOS/nixpkgs/pull/462151.
And not using nss can result in failures where host name resolution is dependent on nss modules like mdns.

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

@lovek323 @Scrumplex

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462625
