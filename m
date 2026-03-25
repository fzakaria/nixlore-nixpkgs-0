From: "Doc-Steve" <Doc-Steve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs-lib: pkgs.formats.yaml destroys order
Date: Wed, 25 Mar 2026 16:08:54 +0000
Message-ID: <503420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503420
X-GitHub-Login: Doc-Steve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

[pkgs.formats.yaml ](https://github.com/NixOS/nixpkgs/blob/1bcf59757a1a3da6ae628ce4039cd8cdd67a5245/pkgs/pkgs-lib/formats.nix#L154) destroys order of yaml. Content gets unnecessary sorted alphabetically, which leads to problems when yaml order contains information.

Reason seems to be the intermediate conversion to JSON, which is unordered.

### Steps to reproduce

Example implementation is [homemanager-dashboard](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/misc/homepage-dashboard.nix) where yaml config files are generated, but order in yaml matters (e.g. in layout settings).

### Expected behaviour

Content of generated yaml is consistent with order in nix source.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/503420
