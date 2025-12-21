From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: orangefs
Date: Sun, 21 Dec 2025 17:32:01 +0000
Message-ID: <473029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473029
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

build the src

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
✦ ❯ nix-build --expr 'with import /home/jrestivo/dev/nixpkgs2 {config.allowUnfree = true;};  orangefs' --substituters ""
these 2 derivations will be built:
  /nix/store/c7829my54a7f2xh9yaf4s0l78bf47a04-orangefs-2.9.8.tar.gz.drv
  /nix/store/asccwca4vg7wblsxa96gh28ssn0avlzp-orangefs-2.9.8.drv
building '/nix/store/c7829my54a7f2xh9yaf4s0l78bf47a04-orangefs-2.9.8.tar.gz.drv'...
structuredAttrs is enabled

trying http://download.orangefs.org/current/source/orangefs-2.9.8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
```

### Additional context

I took a stab at fixing this here: https://github.com/NixOS/nixpkgs/pull/473028

But, after changing the src, there's a bunch more build errors. It looks like maybe the source behind the tag changed?

Partially addresses #471645 

### System metadata

N/A

### Notify maintainers

@markuskowa 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473029
