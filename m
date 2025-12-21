From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openra_2019
Date: Sun, 21 Dec 2025 17:24:16 +0000
Message-ID: <473026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473026
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

build openra_2019.src

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
✦ ❯ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs2 {config.allowUnfree = true;};  openra_2019.src' --substituters ""
this derivation will be built:
  /nix/store/5idrdgxcix4lmc368g85ghf5zr91jvy2-source.drv
building '/nix/store/5idrdgxcix4lmc368g85ghf5zr91jvy2-source.drv'...
structuredAttrs is enabled

trying https://github.com/OpenRA/OpenRA/archive/release-20190314.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 23975k 100 23975k   0     0  3205k     0   0:00:07  0:00:07 --:--:--  4592k
unpacking source archive /build/download.tar.gz
Fetching StyleCopPlus from NuGet
../noget.sh: line 19: unzip: not found
error: Cannot build '/nix/store/5idrdgxcix4lmc368g85ghf5zr91jvy2-source.drv'.
       Reason: builder failed with exit code 127.
       Output paths:
         /nix/store/51c57vsrlrg3v8zmhldcc9f4r9za2wrz-source
       Last 10 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/OpenRA/OpenRA/archive/release-20190314.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > 100 23975k 100 23975k   0     0  3205k     0   0:00:07  0:00:07 --:--:--  4592k
       > unpacking source archive /build/download.tar.gz
       > Fetching StyleCopPlus from NuGet
       > ../noget.sh: line 19: unzip: not found
       For full logs, run:
         nix log /nix/store/5idrdgxcix4lmc368g85ghf5zr91jvy2-source.drv
```

### Additional context

partially addresses #471645 

I imagine the fix is to add unzip *somewhere* but I'm not sure where...

### System metadata

N/A

### Notify maintainers

@@fusion809 @msteen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473026
