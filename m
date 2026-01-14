From: "Sir-DotJ" <Sir-DotJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pantum-driver
Date: Wed, 14 Jan 2026 03:13:39 +0000
Message-ID: <479921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479921
X-GitHub-Login: Sir-DotJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Add the "pantum-driver" to packages:
```
settings.packages = with pkgs; [
    pantum-driver
];
```
2. Rebuild using command:
`sudo nixos-rebuild switch -I nixos-config=/etc/nixos/configuration.nix`

3. Get the following error
```
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building Nix...
building the system configuration...
evaluation warning: The option `hardware.opengl.driSupport32Bit' defined in `/etc/nixos/configuration_public.nix' has been renamed to `hardware.graphics.enable32Bit'.
evaluation warning: The option `hardware.opengl.enable' defined in `/etc/nixos/configuration_public.nix' has been renamed to `hardware.graphics.enable'.
these 5 derivations will be built:
  /nix/store/aa9aajh8x9bm5szg7fpxgk499m9c2b7x-source.drv
  /nix/store/8fli1q4blkczg5n2crcdwis652c68d00-pantum-driver-1.1.123.drv
  /nix/store/8239ld1hf4xl1hhq6fgjrfqh6c647n1r-user-environment.drv
  /nix/store/6xx8v4ngg2hkawciyqlgdmrki5gm77vi-etc.drv
  /nix/store/qviihsblr3xww6f9ifgislxi840fvd6n-nixos-system-nixos-25.05.813768.fd0ca39c92fd.drv
building '/nix/store/aa9aajh8x9bm5szg7fpxgk499m9c2b7x-source.drv'...

trying https://github.com/ArticExploit/pantum-driver/releases/download/1.1.123/Pantum.Ubuntu.Driver.V1_1_123.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/aa9aajh8x9bm5szg7fpxgk499m9c2b7x-source.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/8fli1q4blkczg5n2crcdwis652c68d00-pantum-driver-1.1.123.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8239ld1hf4xl1hhq6fgjrfqh6c647n1r-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6xx8v4ngg2hkawciyqlgdmrki5gm77vi-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qviihsblr3xww6f9ifgislxi840fvd6n-nixos-system-nixos-25.05.813768.fd0ca39c92fd.drv' failed to build
```

### Additional context

The package tries to download a release from github user "ArticExploit" from repository "pantum-driver".
However: such public repository does not exist anymore under that user:
https://github.com/ArticExploit?tab=repositories

So this link is broken:
https://github.com/ArticExploit/pantum-driver

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.05 (Warbler), 25.05.813768.fd0ca39c92fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/pwahsz5hhgq2akm5ziwgcf5z2q29vnpa-nixos-25.05/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479921
