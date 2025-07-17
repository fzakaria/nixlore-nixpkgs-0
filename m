From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tests.fetchgit.dumb-http-signed-tag
Date: Thu, 17 Jul 2025 10:26:29 +0000
Message-ID: <426056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426056
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build --rebuild 'github:NixOS/nixpkgs/fa0ef8a6bb1651aa26c939aeb51b5f499e86b0ec#tests.fetchgit.dumb-http-signed-tag'`

fa0ef8a6bb165 is the current commit on the tip of the master branch, but the problem is external to Nixpkgs and I'm fairly confident will now reproduce on any commit where the test exists.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/xnxdhf1hr4q9my3hqiaggmnppgr5805s-dumb-http-signed-tag-source-salted-pxpgl3930008.drv' failed with exit code 1;
       last 7 log lines:
       > exporting https://git.scottworley.com/pub/git/pinch (rev v3.0.14) into /nix/store/hl30wgm8ji1lm4gndgidlpdxskw8ri34-dumb-http-signed-tag-source-salted-pxpgl3930008
       > Initialized empty Git repository in /nix/store/hl30wgm8ji1lm4gndgidlpdxskw8ri34-dumb-http-signed-tag-source-salted-pxpgl3930008/.git/
       > fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
       > fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
       > fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
       > fatal: unable to access 'https://git.scottworley.com/pub/git/pinch/': Could not resolve host: git.scottworley.com
       > Unable to checkout refs/tags/v3.0.14 from https://git.scottworley.com/pub/git/pinch.
       For full logs, run:
         nix log /nix/store/xnxdhf1hr4q9my3hqiaggmnppgr5805s-dumb-http-signed-tag-source-salted-pxpgl3930008.drv
```

### Additional context

Looks like the problem is dependency on a Git repo at https://git.scottworley.com/pub/git/pinch/, but git.scottworley.com has neither A nor AAAA records.

I expect the fix is going to be to change this test so it depends on a different repository.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

### Notify maintainers

Test introduced by @chkno at 697bba98920fb88ebf84c1564880747739f6f11e / #283663.

Also tagging the git maintainers other than myself: @wmertens @globin @kashw2 @philiptaron.  There's a not-terrible chance I'll get to fixing this myself, but I wanted to raise the issue promptly in case someone else can get to the fix quicker and/or @chkno owns the underlying domain and wants to fix things some other way.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426056
