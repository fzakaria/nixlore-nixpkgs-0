From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/oci-container: allow using environment variables in volumes
Date: Mon, 24 Nov 2025 18:52:14 +0000
Message-ID: <464653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464653
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The ExecStart scripts generated for OCI containers surround volume mounts (`-v`) in single quotes if one tries to use an environment variable, which makes it impossible to use them for specifying mounts.

In case you are wondering, my specific use case is that I generate a configuration file via `ExecStartPre` in [`$RUNTIME_DIRECTORY`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=), but I'm sure there are other cases where using environment variables might be handy.

For example:

```bash
#!/nix/store/l9k32vj2aczxw62134j1x0dsh569jz2l-bash-5.2p37/bin/bash
set -e

exec podman  \
  run \
  --name=gatus \
  --log-driver=journald \
  --cidfile=/run/gatus/ctr-id \
  --cgroups=enabled \
  --sdnotify=conmon \
  -d \
  --replace \
  -v /etc/localtime:/etc/localtime:ro \
  -v '$RUNTIME_DIRECTORY/gatus-config.yaml:/config/config.yaml' \
  --rm \
  --pull missing \
  ghcr.io/twin/gatus:v5.33.0
```

(hard-coding `/run/gatus` instead for `$RUNTIME_DIRECTORY` works around the issue in this case, of course)

### Steps to reproduce

1. define an `oci-container` with a `volume` that uses an environment variable (eg: `$RUNTIME_DIRECTORY`)
2. verify that the generated `ExecStart` script has that volume in single quotes

### Expected behaviour

The volume should be specified in double quotes, so that environment variables could be used 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-1-default, openSUSE Tumbleweed, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - channels(giorgio): `"agenix, catppuccin, home-manager"`
 - nixpkgs: `/nix/store/26wc3g7n8x5pnhlpsmkbxqf732kp4d9n-source`



### Notify maintainers

Can't find who the maintainer is, so pinging @clarkadamp since they authored the last commit (sorry mate)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464653
