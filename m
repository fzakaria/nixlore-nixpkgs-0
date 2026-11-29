From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.oxygen-icons: Including package causes `gtk-update-icon-cache: The generated cache was invalid.` error
Date: Sun, 29 Nov 2026 09:49:43 +0000
Message-ID: <594966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594966
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Hi, as the title says including package kdePackages.oxygen-icons (and it is included in kdePackages.plasma-desktop) causes the gtk-update-icon-cache error preventing a clean rebuild of the system.

```bash
on  main [$!+?] took 2s 
nixos ❯ nix why-depends ./result/sw /nix/store/52kijbmh3yjn9chmn0yl26mdb9li4qdc-oxygen-icons-6.32.0
/nix/store/6fcsjzymh5k1cdfrs60azyk7sxbisdf0-system-path
└───/nix/store/5gdhdj02041ipxa0r9f13jkzgmfkkwv1-plasma-desktop-6.8.3
    └───/nix/store/52kijbmh3yjn9chmn0yl26mdb9li4qdc-oxygen-icons-6.32.0

on  main [$!+?] 
✦ nixos ❯ 
```

### Steps to reproduce

1. enable `services.desktopManager.plasma6.enable`
2. rebuild system
3. see error

### Minimal reproducer

```nix

```

### Expected behaviour

system would build fine

### Screenshots

_No response_

### Relevant log output

```console
...
error: Cannot build '/nix/store/5q1k97jf65jd17xcg9nc2qsclwk47vzs-user-environment.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9y4y03hbaabpg188gkqrjr5h4amhg7z8-user-environment
       Last 4 log lines:
       > created 19303 symlinks in user environment
       > gtk-update-icon-cache: Cache file created successfully.
       > gtk-update-icon-cache: Cache file created successfully.
       > gtk-update-icon-cache: The generated cache was invalid.
       For full logs, run:
         nix log /nix/store/5q1k97jf65jd17xcg9nc2qsclwk47vzs-user-environment.drv
error: Cannot build '/nix/store/dnx3244f7ky50pf2n1akw8w3vdqc4j2m-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/977vgwdn7zmkxr7y8w8khcai85gvzaqr-etc
...
```

### Additional context

sadly build logs are useless:
```
on  main [$!+?] 
✦ nixos ❯ nix log /nix/store/5q1k97jf65jd17xcg9nc2qsclwk47vzs-user-environment.drv
created 19303 symlinks in user environment
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: Cache file created successfully.
gtk-update-icon-cache: The generated cache was invalid.

on  main [$!+?] 
✦ nixos ❯ 
```

due to that I did use llm to find the root cause and I'm fairly certain oxygen-icons is to blame. Similar issue in arch: https://gitlab.archlinux.org/archlinux/packaging/packages/oxygen-icons/-/commit/8d4742d8d6567b47eb10db00ba59196c9924417f 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261113.d5cc683`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos, nixos-hardware, plasma-manager"`
 - nixpkgs: `/nix/store/zakqk45ps6q9s4fjnjqkvp8hdnhkgd5f-source`


### Notify maintainers

(long list, but that's what package search says, sorry)
@K900 @NickCao @SuperSandro2000 @FRidh @LunNova @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594966
