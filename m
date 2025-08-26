From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-slim: .slim-state saved in nonsensical '"$(pwd)"' directory
Date: Tue, 26 Aug 2025 12:02:39 +0000
Message-ID: <437097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437097
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

**Version of package `docker-slim`:**
```
λ slim --version
slim version linux/amd64|Transformer|1.40.11|1.40.11|latest
```
When running `slim build` the program creates a nonsensical directory named `'"$(pwd)"'` which then contains the hidden `.slim-state` directory that `docker-slim` uses to save state files.
```
λ tree -a '"$(pwd)"'
"$(pwd)"
└── .slim-state
    └── images
        └── <image-digest>
            └── artifacts
                ├── creport.json
                ├── Dockerfile.fat
                ├── Dockerfile.reversed
                ├──<some-image>-apparmor-profile
                ├── <some-image-seccomp.json
                └── files.tar

5 directories, 6 files
```
Looking at the package definition, this seems to be due to the invocation of `wrapProgram` in `postInstall`.
```nix
  # docker-slim tries to create its state dir next to the binary (inside the nix
  # store), so we set it to use the working directory at the time of invocation
  postInstall = ''
    wrapProgram "$out/bin/slim" --add-flags '--state-path "$(pwd)"'
  '';
```
### Steps to reproduce

- `nix shell nixpkgs\#docker-slim`
- Run `slim build alpine` in an arbitrary directory
- End up with a directory `"$(pwd)"` in the working directory
```
"$(pwd)"
└── .slim-state
    └── images
        └── <image-digest>
            └── artifacts
                ├── creport.json
                ├── Dockerfile.fat
                ├── Dockerfile.reversed
                ├──<some-image>-apparmor-profile
                ├── <some-image-seccomp.json
                └── files.tar
```
### Expected behaviour

Create `.slim-state` in the actual working directory.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: ...
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3j073h93daccd3sk5nvm241sdpnd1aqz-lix-2.91.3/share`
 - channels(root): `""`
 - nixpkgs: `/home/<user>/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@Br1ght0ne @mbrgm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437097
