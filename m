From: "nlucent" <nlucent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/audiobookshelf: dataDir uses relative path
Date: Sat, 30 Aug 2025 16:18:47 +0000
Message-ID: <438663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438663
X-GitHub-Login: nlucent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

service.audiobookshelf.dataDir forces a relative path from /var/lib

`
WorkingDirectory = "/var/lib/${cfg.dataDir}";
`

### Steps to reproduce

Setting services.audiobookshelf.dataDir = "/full/path" in configuration results in WorkingDirectory to be hardcoded to "/var/lib/ /full/path" in /etc/systemd/system/audiobookshelf.service, causing the service to fail to start.



### Expected behaviour

setting dataDir to a fully qualified path should not prepend /var/lib to WorkingDirectory in the audiobookshelf.service file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - host os: `Linux 6.15.10, NixOS, 25.05 (Warbler), 25.05.808938.84c26d62ce9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-24.11-24.11, nixos-25.05-25.05"`
 - nixpkgs: `/nix/store/grzbi9kwf2jvk6pxyszvi6id9kv6iwj7-nixos-25.05/nixos`


### Notify maintainers

@wietsedv 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438663
