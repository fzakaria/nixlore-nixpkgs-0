From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coq: mechanism to override version is confusing
Date: Sun, 06 Sep 2026 09:44:25 +0000
Message-ID: <560483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560483
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

There's is no clear description on how to override the `coq` package's version in the documentation. Furthermore, without overriding the rocqPackages used, `coqc --version` will not be overridden. This can be confusing for newcomers to nix {and,or} to coq.

Note that I'm not sure if the proposed documentation will be correct after the fusion of coqPackages and rocqPackages.


### Proposed solution

```markdown
To override the coq package as well as the rocq-core package it depends on you can do the following. Note that the version of coq isn't directly passed to rocq-core.

pkgs.coq_9_0.override (oldArgs: {
  version = "9.0.0";
  rocqPackages = oldArgs.rocqPackages.overrideScope (
    _: oldRocqPackages: { rocq-core = oldRocqPackages.rocq-core.override { version = "9.0.0"; }; }
  );
})
```

### Notify maintainers

@vbgl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560483
