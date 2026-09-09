From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extend reasoning of "no downstream kernel" in linux-kernels.nix
Date: Wed, 09 Sep 2026 16:13:16 +0000
Message-ID: <561649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561649
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

This is not about the decision per se, but about making the decision more reasonable for future contributors without needing a large research affort. The current comment reads:

https://github.com/NixOS/nixpkgs/blob/255b6893253ab04f06793f5712c76248ea5f2353/pkgs/top-level/linux-kernels.nix#L43-L45

This comment documents the status quo, which is good to be documented, but does not provide arguments answering why this decision was made.

In parallel there is also a similar tuned mention in the Nixpkgs manual (and neither reference each other):

https://github.com/NixOS/nixpkgs/blob/6424cbb7a267209fd2e11c10725c35c229748f8f/doc/packages/linux.section.md?plain=1#L152-L156

### why this should be documented

E.g. if a new kernel team would emerge now, they would have no idea from this comment understand the why, therefore might decide to lift this restriction until they will probably ran in the same problems as the current (or former) kernel team found itself in.

An obvious git blame is not helpful as neither #179686, #331799 nor #473318 (PR & commit desc.) make clear why the decision was made, they only state that this is the current practice. Other commits I found on these lines did not seem relevant either.

### assumed reasoning after longer research

When explictly searching for I also looked through some [related rejected PRs](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+-state%3Amerged+in%3Atitle+linux+%28downstream+OR+vendor%29+init) and read through (ordered by creation date):
- #173819
- #284391
- #331014
- #545006

To make a humble & hopefully helpful summary (without the expectation of being fully correct nor complete):
- too much maintenance burden compared to advantages ([one source](https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265828916))
- in general too much maintenance burden ([one](https://github.com/NixOS/nixpkgs/pull/173819#pullrequestreview-982190586))
- out of tree possibility ([one](https://github.com/NixOS/nixpkgs/pull/330917#issuecomment-2265649693), [two](https://github.com/NixOS/nixpkgs/pull/173819#pullrequestreview-982190586))
- problems with upstream vendors ([one](https://github.com/NixOS/nixpkgs/pull/330917#pullrequestreview-2207460947), [two](https://github.com/NixOS/nixpkgs/pull/284391#pullrequestreview-2015535193))

### lazy alternative

In code add a link to this issue if you think this is good distillation of your reasoning.

### Proposed solution

```markdown
Decision was taken because (examples):
- end-user security (downstream forks are not updated as fast as upstream)
- maintenance burden on kernel team
- trust issues on upstream forks
- possibility of using kernels from first & third-party flakes (e.g. NixOS/nixos-hardware)
- ...
```

### Notify maintainers

@NixOS/linux-kernel because I hope you know the reasons why the decision was taken at that time / know good reasons to not lift this restriction now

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561649
