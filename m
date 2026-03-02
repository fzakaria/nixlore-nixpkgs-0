From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyter: wrong maintainers referenced
Date: Mon, 02 Mar 2026 19:24:06 +0000
Message-ID: <495922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495922
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable

### Describe the bug

The `jupyter` package uses an override on `python3.buildEnv` and inherits its meta, which has the Python team as its maintainers.

This means I now get notifications and am listed as maintainer for the package, which I am not.

This was probably caused by 86eb3a994ed6f101ed4b3c19025e8133423bcca8.

### Steps to reproduce

```
nix-repl> :p jupyter.meta.teams       
[
  {
    enableFeatureFreezePing = true;
    members = [
      {
        email = "hexa@darmstadt.ccc.de";
        github = "mweinelt";
        githubId = 131599;
        matrix = "@hexa:lossy.network";
        name = "Martin Weinelt";
      }
      {
        email = "nixpkgs@natsukium.com";
        github = "natsukium";
        githubId = 25083790;
        keys = [
          { fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53"; }
        ];
        name = "Tomoya Otabi";
      }
    ];
    scope = "Maintain the Python interpreter and related packages.";
    shortName = "Python";
  }
]

nix-repl> jupyter.meta.description
"High-level dynamically-typed programming language"

nix-repl> jupyter.meta.changelog
"https://docs.python.org/release/3.13.12/whatsnew/changelog.html"
```


### Expected behaviour

Inherit the correct meta.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

unstable / 6e68c516e0afd58a56d42333497ffff3e2123da3

### Notify maintainers

@GaetanLepage @natsukium @thomasjm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495922
