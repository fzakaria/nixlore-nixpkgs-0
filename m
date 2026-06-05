From: "vpochapuis" <vpochapuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Manual: Potential wrong argument in new system.nix code snippet example
Date: Fri, 05 Jun 2026 03:45:56 +0000
Message-ID: <528208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528208
X-GitHub-Login: vpochapuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Dear Nixpkgs maintainers,

(Note: this issue is about a potential quirk in the official release documentation, if this isn't the place for it, please let me know where to notify about this kind of problems and I will directly close it)

I have successfully upgraded from NixOS 25.11 to 26.05 following the provided instructions at: https://nixos.org/manual/nixos/stable/release-notes#sec-release-26.05

However, during this upgrade i encountered the issue that the `builtins.fetchTarball` attribute `hash` that is mentioned in the official documentation linked above, doesn't exist and instead should be `sha256`.
Related error message:
> error: unsupported argument 'hash' to 'fetchTarball'

Official Example:
```nix
nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c217913993d6.tar.gz";
    hash = "sha256-D1PA3xQv/s4W3lnR9yJFSld8UOLr0a/cBWMQMXS+1Qg="; # Culprit
  };
```

Modified  Example:
```nix
nixpkgs = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c217913993d6.tar.gz";
    sha256 = "sha256-D1PA3xQv/s4W3lnR9yJFSld8UOLr0a/cBWMQMXS+1Qg="; # Working
  };
```

I wanted to report this potential issue in case other people that were trying to use the new `system.nix` file stumbled on this, in the hope of making things smoother for everyone.


### Steps to reproduce

Follow the instructions at https://nixos.org/manual/nixos/stable/release-notes#sec-release-26.05 and reuse the `system.nix` code snippet example.

### Expected behaviour

`nixos-rebuild` to work smoothly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/qxz469l4pfyg9i0ssch3jwll7k5faq6m-nixos-26.05/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/528208
