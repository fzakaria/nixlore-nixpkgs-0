From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn-berry_3-fetcher: fails to fetch due to Anubis
Date: Fri, 06 Nov 2026 15:11:47 +0000
Message-ID: <584045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584045
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Anubis is protecting `cyberchaos.dev`. Due to this, the url it tries to fetch: "https://cyberchaos.dev/api/v4/projects/yuka%2Fyarn-berry-fetcher/repository/archive.tar.gz?sha=refs%2Ftags%2F1.3.1" does not work.

### Steps to reproduce

`nix-build -A yarn-berry_3-fetcher` without the cache

### Minimal reproducer

```nix

```

### Expected behaviour

Should fetch

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/digy9s9c9x8y6ajrxhk9wqvalpnh3h9x-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/80pxg0k91074ck844afycnl82glxjj06-source
       Last 14 log lines:
       >
       > trying https://cyberchaos.dev/api/v4/projects/yuka%2Fyarn-berry-fetcher/repository/archive.tar.gz?sha=refs%2Ftags%2F1.3.1
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0                              0
       > 100   7076   0   7076   0      0  31744      0                              0
       > 100   7076   0   7076   0      0  31740      0                              0
       > 100   7076   0   7076   0      0  31738      0                              0
       > unpacking source archive /build/archive.tar.gz?sha=refs%2Ftags%2F1.3.1
       > tar: This does not look like a tar archive
       > tar: Skipping to next header
       > tar: Exiting with failure status due to previous errors
       > do not know how to unpack source archive /build/archive.tar.gz?sha=refs%2Ftags%2F1.3.1
       For full logs, run:
         nix log /nix/store/digy9s9c9x8y6ajrxhk9wqvalpnh3h9x-source.drv
error: Cannot build '/nix/store/w91grcvi6j6iya8cfqpmxdp5fqr7ywd4-yarn-berry-4-fetcher-1.3.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/74lkkzfb6anpf0qwadpr33hipa62g14s-yarn-berry-4-fetcher-1.3.1
```

### Additional context

_No response_

### System metadata

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

### Notify maintainers

@flokli 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/584045
