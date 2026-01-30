From: "smacz42" <smacz42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prometheus: enableAgent mode outdated
Date: Fri, 30 Jan 2026 15:23:34 +0000
Message-ID: <485366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485366
X-GitHub-Login: smacz42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The enableAgent parameter should be `--agent` rather than `--enable-feature=agent` since Prometheus 3.0: https://github.com/prometheus-community/helm-charts/issues/6431 

Otherwise, this error gets thrown at startup:

```
level=WARN source=main.go:300 msg="Unknown option for --enable-feature" option=agent
```

### Steps to reproduce

pass `enableAgent = true` to prometheus and observe the error.

### Expected behaviour

The `enableAgent = true should set the required flag as described above.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
[root@hub-andrewcz-org-firefly-redis-ct1:~]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux
copying path '/nix/store/lfwfj17y9fpjb73nsj2m35rmkh587a0x-stdenv-linux' from 'http://hub-andrewcz-org-nixcache.andrewcz.net'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-2-pve, NixOS, 25.05 (Warbler), 25.05.813814.ac62194c3917`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m5bkrlkiavks90qb741k4jwwykcisgmc-nixos/nixos`

```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485366
