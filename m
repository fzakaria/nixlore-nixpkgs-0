From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mastodon: mastodon-tootctl broken when using sudo-rs
Date: Fri, 22 Aug 2025 09:55:33 +0000
Message-ID: <435839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435839
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The mastodon-tootctl wrapper does not work when the system is configured to use sudo-rs.

### Steps to reproduce

Add the following configuration to the system running Mastodon:

```nix
security.sudo.enable = false;
security.sudo-rs.enable = true;
```

Then try to run any tootctl command:

```bash
mastodon-tootctl
```

### Expected behaviour

The mastodon-tootctl wrapper works when using sudo-rs

### Screenshots

_No response_

### Relevant log output

```console
warning: preserving the entire environment is not supported, `--preserve-env` is ignored
The RAILS_ENV environment variable is not set.

Please set it correctly depending on context:

  - Use "production" for a live deployment of the application
  - Use "development" for local feature work
  - Use "test" when running the automated spec suite
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@happy-river @erictapen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/435839
