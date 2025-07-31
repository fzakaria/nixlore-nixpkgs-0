From: "yehorb" <yehorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bash
Date: Thu, 31 Jul 2025 20:50:51 +0000
Message-ID: <429953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429953
X-GitHub-Login: yehorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
user@host:~/.config/dotfiles/home-manager$ nix build nixpkgs#bash --no-substitute --print-build-logs --rebuild
bash>
bash> trying https://ftpmirror.gnu.org/bash/bash-5.3.tar.gz
bash>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
bash>                                  Dload  Upload   Total   Spent    Left  Speed
bash>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
bash> 100 10.8M  100 10.8M    0     0  3514k      0  0:00:03  0:00:03 --:--:-- 5636k
error: hash mismatch in fixed-output derivation '/nix/store/phg0qkl545h3jilmf17xgp3gjw43xzfl-bash-5.3.tar.gz.drv':
         specified: sha256-Yt1JxEw5ntGz9/cx6Hp4IzTYNPCOCYo18sh1R9Xbsmk=
            got:    sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=
error: 1 dependencies of derivation '/nix/store/fw5vnxnkaj9j0pr6x3nl33d46a5kh93j-bash-interactive-5.3p0.drv' failed to build
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303710495

### Relevant log output

```console
user@host:~/.config/dotfiles/home-manager$ nix build nixpkgs#bash --no-substitute --print-build-logs --rebuild
bash>
bash> trying https://ftpmirror.gnu.org/bash/bash-5.3.tar.gz
bash>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
bash>                                  Dload  Upload   Total   Spent    Left  Speed
bash>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
bash> 100 10.8M  100 10.8M    0     0  3514k      0  0:00:03  0:00:03 --:--:-- 5636k
error: hash mismatch in fixed-output derivation '/nix/store/phg0qkl545h3jilmf17xgp3gjw43xzfl-bash-5.3.tar.gz.drv':
         specified: sha256-Yt1JxEw5ntGz9/cx6Hp4IzTYNPCOCYo18sh1R9Xbsmk=
            got:    sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=
error: 1 dependencies of derivation '/nix/store/fw5vnxnkaj9j0pr6x3nl33d46a5kh93j-bash-interactive-5.3p0.drv' failed to build
```

### Additional context

It looks like the file [`bash-5.3.tar.gz`](https://ftp.gnu.org/gnu/bash/bash-5.3.tar.gz) was updated on 2025-07-30 10:07, which is after the package was updated in `nixpkgs`. The updated file has the different hash `sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=` compared to the one currently in master. The last Hydra build (as of now) occurred at 	2025-07-28 13:06:23 (before the file was updated) and completed successfully. The issue only arises with `--no-substitute`, otherwise the cached build is fetched correctly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-64-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pblssrhzwbh37byhw2m5kj51afp5ygvr-nixpkgs/nixpkgs`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429953
