From: "EliRibble" <EliRibble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/glitchtip: cannot upload symbols
Date: Wed, 27 Aug 2025 15:58:06 +0000
Message-ID: <437561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437561
X-GitHub-Login: EliRibble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When using `sentry-cli` to upload symbols to a Glitchtip running on NixOS you'll get a failure. Log from the server:

```
Aug 27 15:10:23 corp gunicorn[1083115]: Bad Request: /api/0/organizations/gleipnir-llc/chunk-upload/
```

Interestingly, the log from the _client_ is much more informative:

```
error: API request failed

Caused by:
    sentry reported an error: [Errno 30] Read-only file system: '/nix/store/yr56yfbx3p4c2ilxczc55w0vj0pvbcwb-glitchtip-4.2.10/lib/glitchtip/uploads/file_blobs' (http status: 400)
```


### Steps to reproduce

Install Glitchtip via the NixOS option:

```
services.glitchtip.enable = true;
```

This will create a systemd service with the following:

```
...
[Service]
...
WorkingDirectory=/nix/store/yr56yfbx3p4c2ilxczc55w0vj0pvbcwb-glitchtip-4.2.10/lib/glitchtip
```

[the code](https://gitlab.com/glitchtip/glitchtip-backend/-/blob/master/apps/files/models.py#L37) then just adds `uploads/file_blobs` to the current working directory when handling uploads, which attempts to write inside the read-only filesystem and fails.

### Expected behaviour

There should be a module setting for setting the location to write files, it should default to something like `/var/lib/glitchtip`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250713.dfcd5b9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos-25.05"`
 - nixpkgs: `/nix/store/zk8v61cpk1wprp9ld5ayc1g5fq4pdkwv-source`

### Notify maintainers

@Defelo  @felbinger 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437561
