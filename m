From: "pikeas" <pikeas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uutils-coreutils: 0.8.0 package size 100x larger
Date: Tue, 07 Apr 2026 18:12:06 +0000
Message-ID: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675
X-GitHub-Login: pikeas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```
$  nix path-info -sh $(nix eval --raw nixpkgs#uutils-coreutils-noprefix)
/nix/store/vs7n1f2vbpfiv83syk7am0z21bnn0rhz-uutils-coreutils-0.8.0	   1.4 GiB
```

AI assisted debugging points to https://github.com/uutils/coreutils/commit/fb76aba95b35bf12b0175d67e4b10b2f9910c5df, which changed from symlinks to hardlinks.


### Steps to reproduce

Install uutils-coreutils and check size.

### Expected behaviour

Installation should match 0.7.0's size of ~15 MB.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-64-generic, Ubuntu, 25.10 (Questing Quokka), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.17.2) 2.33.3`
 - nixpkgs: `/nix/store/rnl26cvpvysyz45r042rrypqm5v2gj3f-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507675
