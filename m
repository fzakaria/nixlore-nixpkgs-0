From: "tones111" <tones111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor
Date: Thu, 23 Apr 2026 13:03:24 +0000
Message-ID: <512774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512774
X-GitHub-Login: tones111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

My NixOS flake configuration is pointing at `nixos-unstable-small` and contains
```
home-manager.users.xxx.programs.zed-editor.enable = true;
```

If I `nix flake update` followed by `nixos-rebuild build` I get an error while trying to build `zed-editor`.

My flake.lock is pointing at nixpkgs rev fec2c46cca5bf9767486a290abae51200b656d69


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326948859

### Relevant log output

```console
Exception: Failed to fetch file from https://crates.io/api/v1/crates/cached_proc_macro_types/0.1.1/download. Status code: 403
```

### Additional context

The 403 error code is surprising.  I'm able to download the file locally.

```
$ curl -L -w "%{http_code}\n" https://crates.io/api/v1/crates/cached_proc_macro_types/0.1.1/download -O
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100   1813 100   1813   0      0   2156      0                              0
200

$ md5sum download
d24391818bb2ad50a532b8f9d676d21a  download
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260409.0c33d38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/8h0aqffan2np6f28n8mz6rbkq4ndnhbn-source`

### Notify maintainers

@GaetanLepage @niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512774
