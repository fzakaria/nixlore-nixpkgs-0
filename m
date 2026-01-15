From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentelemetry-collector: All versions after 0.124.0 are still actually 0.124.0
Date: Thu, 15 Jan 2026 11:47:21 +0000
Message-ID: <480348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480348
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`opentelemetry-collector` and `opentelemetry-collector-contrib` are showing up as version `0.124.0` regardless of any update since NixOS 25.05. They should be `0.135.0` in NixOS 25.11 and `0.142.0` in unstable as of 2026-01-14.

### Steps to reproduce
```
% nixos-version
25.11.3064.64049ca74d63 (Xantusia)
% nix-shell -p '(import <nixpkgs> { overlays=[]; config={}; }).opentelemetry-collector'
this path will be fetched (22.01 MiB download, 120.31 MiB unpacked):
  /nix/store/74d93g23x3jnk489yzb1c1qyrdpn5cgd-otelcol-0.135.0
copying path '/nix/store/74d93g23x3jnk489yzb1c1qyrdpn5cgd-otelcol-0.135.0' from 'https://cache.nixos.org'...
% /nix/store/74d93g23x3jnk489yzb1c1qyrdpn5cgd-otelcol-0.135.0/bin/otelcol --version
otelcol version 0.124.0
```
And the same result for `opentelemetry-collector-contrib`, with features that should be present in 0.135.0 very much not working.

### Expected behaviour

`otelcol --version` should match `opentelemetry-collector.version` in nixpkgs.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The hashes in `pkgs/tools/misc/opentelemetry-collector/releases.nix` have not been updated to match the changes in `builder.nix`; as a result the new versions are getting the `open-telemetry/opentelemetry-collector-releases` commit from GitHub.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3064.64049ca74d63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/8i9iw9a8d6wkz9smfb5rrzg9m1ig5svi-nixos-25.11.3064.64049ca74d63/nixos`

### Notify maintainers

@uri-canva @06kellyjac @zimbatm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480348
