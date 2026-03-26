From: "Melurann" <Melurann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cewl: fails with "getoptlong gem not installed"
Date: Thu, 26 Mar 2026 19:10:51 +0000
Message-ID: <503826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503826
X-GitHub-Login: Melurann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The cewl package fails to run because getoptlong is missing from gemset.nix

### Steps to reproduce

```
nix-shell -p cewl
cewl --help
```

### Expected behaviour

CeWL should print its usage and run normally

### Screenshots

_No response_

### Relevant log output

```console
CeWL 5.5.2 (Grouping) Robin Wood (robin@digi.ninja) (https://digi.ninja/)
Error: getoptlong gem not installed
    Run 'bundle install' to install all the required gems
```

### Additional context

`getoptlong` isn't listed in CeWL's upstream `Gemfile`, it's instead `require`'d directly in the [source code](https://github.com/digininja/CeWL/blob/2f17ee1c84354362d296ead7c3836066749bfd0f/cewl.rb#L25). It was previously part of Ruby's standard library, so this worked without an explicit dependency. In newer Ruby versions it was extracted into a separate gem, but CeWL's upstream has not updated their `Gemfile` to reflect this.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`

 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503826
