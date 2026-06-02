From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: highlight
Date: Tue, 02 Jun 2026 16:30:36 +0000
Message-ID: <527203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527203
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs/f7fab756f135908cbac30bd449ab92b2755ae4b5#highlight`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/330706999

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/gmj39flzaws17rzp6al601589ggggq0q-source
source root is source
Running phase: patchPhase
applying patch /nix/store/x4cwr8y7fpm2ni9y1cx3b1sjhpizm4lw-shellscript-crash-fix.patch
patching file langDefs/shellscript.lang
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file langDefs/shellscript.lang.rej
```
### Additional context

Bisect result: (#523647)
```
f7fab756f135908cbac30bd449ab92b2755ae4b5 is the first bad commit
commit f7fab756f135908cbac30bd449ab92b2755ae4b5 (HEAD)
Merge: 5ce911fd0300 89cdd4c6ea2f
Author: dotlambda <github@dotlambda.de>
Date:   Mon Jun 1 04:20:47 2026 +0000

    highlight: 4.19 -> 4.20 (#523647)

 pkgs/tools/text/highlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
Interestingly, this is the merge commit, not the commit on the PR branch (which builds fine, and passed nixpkgs-review)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 26.05 (Yarara), 26.05.20260503.73c703c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/ps8fhbglachs62pf47aw3rzx8zfij8sp-source`

### Notify maintainers

Package has no maintainers. CC @dotlambda who merged the r-ryantm PR

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527203
