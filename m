From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wireshark-qt / wireshark
Date: Sun, 03 May 2026 07:26:00 +0000
Message-ID: <516051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516051
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix-shell -p wireshark
these 2 derivations will be built:
  /nix/store/7sj663dx4vl5n972s0825n6c3xxsvk7d-source.drv
  /nix/store/nd457w8kzlwq7ylkyw3vb0h5404s1sxq-wireshark-qt-4.6.5.drv
building '/nix/store/7sj663dx4vl5n972s0825n6c3xxsvk7d-source.drv'...
structuredAttrs is enabled

trying https://gitlab.com/api/v4/projects/wireshark%2Fwireshark/repository/archive.tar.gz?sha=refs%2Ftags%2Fv4.6.5
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 70.81M   0 70.81M   0      0  6.91M      0           00:10          6.87M
unpacking source archive /build/archive.tar.gz?sha=refs%2Ftags%2Fv4.6.5
error: hash mismatch in fixed-output derivation '/nix/store/7sj663dx4vl5n972s0825n6c3xxsvk7d-source.drv':
         specified: sha256-U30OJ8m+L/EVLN7NrqWNl77IMaO2cnw2N5uWzLVJE30=
            got:    sha256-Zvrwxjp4LK2J3QnxmPxKKrU01YHQvPyp54UWzeGNCjA=
error: Cannot build '/nix/store/nd457w8kzlwq7ylkyw3vb0h5404s1sxq-wireshark-qt-4.6.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m4p48k3awfibc25in7qiqlfs58jy4f7p-wireshark-qt-4.6.5-dev
         /nix/store/rszgh0vabkc1yrggs4aczhin8vg8bqfw-wireshark-qt-4.6.5
error: Build failed due to failed dependency
```

```
hydra-check wireshark
Build Status for nixpkgs.wireshark.x86_64-linux on jobset nixos/unstable
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.wireshark.x86_64-linux
✖ (Dependency failed)  wireshark-qt-4.6.5  2026-05-02  https://hydra.nixos.org/build/327821627
✔                      wireshark-qt-4.6.4  2026-04-23  https://hydra.nixos.org/build/326929816
✔                      wireshark-qt-4.6.4  2026-03-19  https://hydra.nixos.org/build/324354333
✔                      wireshark-qt-4.6.4  2026-03-02  https://hydra.nixos.org/build/323064730
✔                      wireshark-qt-4.6.4  2026-02-28  https://hydra.nixos.org/build/323007041
✔                      wireshark-qt-4.6.3  2026-02-23  https://hydra.nixos.org/build/322246109
✔                      wireshark-qt-4.6.3  2026-02-02  https://hydra.nixos.org/build/320821714
✔                      wireshark-qt-4.6.3  2026-01-23  https://hydra.nixos.org/build/319843308
✔                      wireshark-qt-4.6.3  2026-01-21  https://hydra.nixos.org/build/319544373
✔                      wireshark-qt-4.6.2  2026-01-01  https://hydra.nixos.org/build/317964018
```https://hydra.nixos.org/build/327821627

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327821627

### Relevant log output

```console
specified: sha256-U30OJ8m+L/EVLN7NrqWNl77IMaO2cnw2N5uWzLVJE30=
            got:    sha256-Zvrwxjp4LK2J3QnxmPxKKrU01YHQvPyp54UWzeGNCjA=
```

### Additional context

I have to clue if I should report build errors that can be seen on hydra ("Capt'n obvious")

### System metadata

-

### Notify maintainers


@bjornfor @fpletz
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516051
